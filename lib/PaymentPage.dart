import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; //

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKeyCard = GlobalKey<FormState>();
  final _formKeyBank = GlobalKey<FormState>();
  final supabase = Supabase.instance.client; //

  final PageController _cardPageController = PageController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _routingNumberController = TextEditingController();

  int _currentCardIndex = 0;
  bool _isLoading = true;
  List<dynamic> _savedMethods = []; // Fetched from Supabase

  final List<String> _cardTypes = ['Visa', 'Mastercard', 'Rupay', 'Amex', 'PayPal'];
  final List<String> _bankNames = ['State Bank of India', 'HDFC Bank', 'ICICI Bank', 'Punjab National Bank', 'Bank of Baroda', 'Canara Bank'];

  String? _selectedCardType;
  String? _selectedBankName;

  static const Color _primaryButtonColorStart = Color(0xFF8A2BE2);
  static const Color _primaryButtonColorEnd = Color(0xFF4B0082);
  static const Color _formFieldColor = Color(0xFF2A2A2A);

  @override
  void initState() {
    super.initState();
    _fetchPaymentData(); // Load data on initialization
    _cardPageController.addListener(() {
      if (_cardPageController.hasClients) {
        setState(() {
          _currentCardIndex = _cardPageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    _cardHolderController.dispose();
    _accountNumberController.dispose();
    _routingNumberController.dispose();
    _cardPageController.dispose();
    super.dispose();
  }

  // --- DATABASE LOGIC ---

  Future<void> _fetchPaymentData() async {
    try {
      final user = supabase.auth.currentUser; //
      if (user == null) return;

      final data = await supabase
          .from('payment_methods')
          .select()
          .eq('user_id', user.id); //

      setState(() {
        _savedMethods = data as List<dynamic>;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Fetch Error: $e");
      setState(() => _isLoading = false);
    }
  }

  Future<void> _addCard() async {
    if (_formKeyCard.currentState!.validate()) {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      try {
        await supabase.from('payment_methods').insert({
          'user_id': user.id, //
          'bank_name': 'N/A',
          'card_holder_name': _cardHolderController.text,
          'card_last_four': _cardNumberController.text.substring(12), // Security: Store only last 4
          'card_type': _selectedCardType,
          'expiry_date': _expiryDateController.text,
        });

        _clearCardFields();
        await _fetchPaymentData(); // Refresh UI
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Card added successfully!'), backgroundColor: Colors.green));
      } catch (e) {
        debugPrint("Card Save Error: $e");
      }
    }
  }

  Future<void> _linkBankAccount() async {
    if (_formKeyBank.currentState!.validate()) {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      try {
        await supabase.from('payment_methods').insert({
          'user_id': user.id, //
          'bank_name': _selectedBankName,
          'card_last_four': _accountNumberController.text.substring(_accountNumberController.text.length - 4),
          'card_type': 'Bank Account',
        });

        _clearBankFields();
        await _fetchPaymentData(); // Refresh UI
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bank linked successfully!'), backgroundColor: Colors.green));
      } catch (e) {
        debugPrint("Bank Save Error: $e");
      }
    }
  }

  Future<void> _removeMethod(String id) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _formFieldColor,
        title: const Text('Remove Payment Method?', style: TextStyle(color: Colors.white)),
        content: const Text('This action cannot be undone.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Remove', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await supabase.from('payment_methods').delete().eq('id', id); //
        await _fetchPaymentData();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Method removed')));
      } catch (e) {
        debugPrint("Delete error: $e");
      }
    }
  }

  void _clearCardFields() {
    _cardHolderController.clear();
    _cardNumberController.clear();
    _expiryDateController.clear();
    _cvvController.clear();
    _selectedCardType = null;
  }

  void _clearBankFields() {
    _selectedBankName = null;
    _accountNumberController.clear();
    _routingNumberController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cards = _savedMethods.where((m) => m['card_type'] != 'Bank Account').toList();
    final banks = _savedMethods.where((m) => m['card_type'] == 'Bank Account').toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Payment', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(padding: EdgeInsets.all(16.0), child: Text('My Cards', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white))),

            if (cards.isEmpty)
              const Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Text("No cards saved.", style: TextStyle(color: Colors.white70)))
            else
              _buildCarousel(cards),

            const SizedBox(height: 32),
            _buildCardForm(),
            const SizedBox(height: 32),
            _buildBankSection(banks),
            _buildBankForm(),
          ],
        ),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildCarousel(List<dynamic> cards) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _cardPageController,
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return Stack(
                children: [
                  _buildCardUI(card),
                  Positioned(
                    top: 20, right: 30,
                    child: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.white),
                        onPressed: () => _removeMethod(card['id'])
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text('${_currentCardIndex + 1} / ${cards.length}', style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget _buildCardUI(dynamic card) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: card['card_type'] == 'Visa' ? [Colors.blue, Colors.blueGrey] : [Colors.red, Colors.redAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(card['card_type'] ?? 'Card', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text("**** **** **** ${card['card_last_four']}", style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Card Holder', style: TextStyle(color: Colors.white70, fontSize: 10)),
                  Text(card['card_holder_name'] ?? '', style: const TextStyle(color: Colors.white)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Expires', style: TextStyle(color: Colors.white70, fontSize: 10)),
                  Text(card['expiry_date'] ?? '', style: const TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardForm() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKeyCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add New Card', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            const Divider(color: Colors.white24),
            const SizedBox(height: 16),
            _buildTextFormField(controller: _cardHolderController, label: 'Card Holder Name', icon: Icons.person),
            const SizedBox(height: 16),
            _buildTextFormField(
              controller: _cardNumberController,
              label: 'Card Number',
              icon: Icons.credit_card,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(16)],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildTextFormField(controller: _expiryDateController, label: 'MM/YY', icon: Icons.calendar_today, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4), _ExpiryDateInputFormatter()])),
                const SizedBox(width: 16),
                Expanded(child: _buildTextFormField(controller: _cvvController, label: 'CVV', icon: Icons.lock, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)])),
              ],
            ),
            const SizedBox(height: 16),
            _buildDropdownFormField(label: 'Card Type', items: _cardTypes, selectedValue: _selectedCardType, onChanged: (val) => setState(() => _selectedCardType = val), icon: Icons.payment),
            const SizedBox(height: 32),
            _buildGradientButton(label: 'Add Card', onPressed: _addCard),
          ],
        ),
      ),
    );
  }

  Widget _buildBankSection(List<dynamic> banks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Text('Linked Bank Accounts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white))),
        const Divider(color: Colors.white24, indent: 16, endIndent: 16),
        if (banks.isEmpty)
          const Padding(padding: EdgeInsets.all(16.0), child: Text("No linked bank accounts.", style: TextStyle(color: Colors.white70)))
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: banks.length,
            itemBuilder: (context, index) => ListTile(
              leading: const Icon(Icons.account_balance, color: Colors.white),
              title: Text(banks[index]['bank_name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text('Account: **** ${banks[index]['card_last_four']}', style: const TextStyle(color: Colors.white70)),
              trailing: IconButton(icon: const Icon(Icons.remove_circle_outline, color: Colors.red), onPressed: () => _removeMethod(banks[index]['id'])),
            ),
          ),
      ],
    );
  }

  Widget _buildBankForm() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKeyBank,
        child: Column(
          children: [
            _buildDropdownFormField(label: 'Select Bank', items: _bankNames, selectedValue: _selectedBankName, onChanged: (val) => setState(() => _selectedBankName = val), icon: Icons.account_balance),
            const SizedBox(height: 16),
            _buildTextFormField(controller: _accountNumberController, label: 'Account Number', icon: Icons.account_balance_wallet, keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            _buildTextFormField(controller: _routingNumberController, label: 'IFSC / Routing Number', icon: Icons.alt_route),
            const SizedBox(height: 32),
            _buildGradientButton(label: 'Link Account', onPressed: _linkBankAccount),
          ],
        ),
      ),
    );
  }

  // --- SHARED UI HELPERS ---

  Widget _buildGradientButton({required String label, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [_primaryButtonColorStart, _primaryButtonColorEnd]), borderRadius: BorderRadius.circular(10.0)),
      child: ElevatedButton(onPressed: onPressed, style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 16.0)), child: Text(label, style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold))),
    );
  }

  Widget _buildTextFormField({required TextEditingController controller, required String label, required IconData icon, TextInputType keyboardType = TextInputType.text, List<TextInputFormatter>? inputFormatters}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      inputFormatters: inputFormatters,
      decoration: InputDecoration(labelText: label, labelStyle: const TextStyle(color: Colors.white70), prefixIcon: Icon(icon, color: Colors.grey), filled: true, fillColor: _formFieldColor, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide.none)),
      validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
    );
  }

  Widget _buildDropdownFormField({required String label, required List<String> items, required String? selectedValue, required ValueChanged<String?> onChanged, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: _formFieldColor, borderRadius: BorderRadius.circular(10.0)),
      child: DropdownButtonFormField<String>(
        value: selectedValue,
        isExpanded: true,
        hint: Text(label, style: const TextStyle(color: Colors.white70)),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.white70),
        dropdownColor: Colors.grey[800],
        style: const TextStyle(color: Colors.white),
        items: items.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
        onChanged: onChanged,
        validator: (val) => val == null ? 'Required' : null,
      ),
    );
  }
}

class _ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length >= 2) {
      String month = text.substring(0, 2);
      if (int.parse(month) > 12) return oldValue;
      text = text.length > 2 ? '$month/${text.substring(2)}' : '$month/';
    }
    return newValue.copyWith(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}