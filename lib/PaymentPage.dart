import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKeyCard = GlobalKey<FormState>();
  final _formKeyBank = GlobalKey<FormState>();

  final PageController _cardPageController = PageController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();

  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _routingNumberController = TextEditingController();

  int _currentCardIndex = 0;

  final List<Map<String, String>> _savedCards = [
    {
      'cardNumber': '**** **** **** 1234',
      'cardHolder': 'John Doe',
      'expiryDate': '12/25',
      'cardType': 'Visa',
      'color': 'red',
    },
    {
      'cardNumber': '**** **** **** 5678',
      'cardHolder': 'John Doe',
      'expiryDate': '08/26',
      'cardType': 'MasterCard',
      'color': 'blue',
    },
  ];

  final List<Map<String, String>> _savedBankAccounts = []; // New list for bank accounts

  String? _selectedCardType;
  String? _selectedBankName;

  final List<String> _cardTypes = ['Visa', 'Mastercard', 'Rupay', 'Amex', 'PayPal'];
  final List<String> _bankNames = ['State Bank of India', 'HDFC Bank', 'ICICI Bank', 'Punjab National Bank', 'Bank of Baroda', 'Canara Bank'];

  static const Color _primaryButtonColor = Color(0xFF8A2BE2);
  static const Color _primaryButtonColorStart = Color(0xFF8A2BE2);
  static const Color _primaryButtonColorEnd = Color(0xFF4B0082);
  static const Color _formFieldColor = Color(0xFF2A2A2A);

  @override
  void initState() {
    super.initState();
    _cardPageController.addListener(() {
      setState(() {
        _currentCardIndex = _cardPageController.page!.round();
      });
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

  void _addCard() {
    if (_formKeyCard.currentState!.validate()) {
      setState(() {
        final newCard = {
          'cardNumber': _cardNumberController.text.replaceRange(0, 12, '**** **** **** '),
          'cardHolder': _cardHolderController.text,
          'expiryDate': _expiryDateController.text,
          'cardType': _selectedCardType!,
          'color': 'blue',
        };
        _savedCards.add(newCard);

        _cardHolderController.clear();
        _cardNumberController.clear();
        _expiryDateController.clear();
        _cvvController.clear();
        _selectedCardType = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Card added successfully!')),
      );

      _cardPageController.animateToPage(
        _savedCards.length - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _linkBankAccount() {
    if (_formKeyBank.currentState!.validate()) {
      setState(() {
        final newAccount = {
          'bankName': _selectedBankName!,
          'accountNumber': _accountNumberController.text.replaceRange(0, _accountNumberController.text.length - 4, '**** **** '),
        };
        _savedBankAccounts.add(newAccount);

        _selectedBankName = null;
        _accountNumberController.clear();
        _routingNumberController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bank account linked successfully!')),
      );
    }
  }

  Widget _buildPaymentCard(
      {required String cardNumber,
        required String cardHolder,
        required String expiryDate,
        required String cardType,
        required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15.0),
        gradient: LinearGradient(
          colors: color == Colors.red
              ? [const Color(0xFFD32F2F), const Color(0xFFC62828)]
              : [const Color(0xFF1976D2), const Color(0xFF1565C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cardType,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                cardType == 'Visa' ? Icons.credit_card : Icons.payment,
                color: Colors.white,
              ),
            ],
          ),
          Text(
            cardNumber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              letterSpacing: 2.0,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Card Holder',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    cardHolder,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Expires',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    expiryDate,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: _formFieldColor,
      ),
      validator: validator ?? (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your $label';
        }
        return null;
      },
    );
  }

  Widget _buildDropdownFormField({
    required String label,
    required List<String> items,
    required String? selectedValue,
    required ValueChanged<String?> onChanged,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: _formFieldColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: DropdownButtonFormField<String>(
        value: selectedValue,
        isExpanded: true,
        hint: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(color: Colors.white70)),
          ],
        ),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.white70),
        dropdownColor: Colors.grey[800],
        style: const TextStyle(color: Colors.white, fontSize: 16),
        items: items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: onChanged,
        validator: validator ?? (value) {
          if (value == null) {
            return 'Please select an option';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Payment', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'My Cards',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            // Card Carousel
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _cardPageController,
                itemCount: _savedCards.length,
                itemBuilder: (context, index) {
                  final card = _savedCards[index];
                  return _buildPaymentCard(
                    cardNumber: card['cardNumber']!,
                    cardHolder: card['cardHolder']!,
                    expiryDate: card['expiryDate']!,
                    cardType: card['cardType']!,
                    color: card['color'] == 'red'
                        ? Colors.red
                        : Colors.blue,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // Card Carousel Navigation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white70, size: 18),
                    onPressed: () {
                      _cardPageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                  ),
                  Text(
                    '${_currentCardIndex + 1} / ${_savedCards.length}',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 18),
                    onPressed: () {
                      _cardPageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Add New Card',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Divider(color: Colors.white24, indent: 16, endIndent: 16),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKeyCard,
                child: Column(
                  children: [
                    _buildTextFormField(
                      controller: _cardHolderController,
                      label: 'Card Holder Name',
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _cardNumberController,
                      label: 'Card Number',
                      icon: Icons.credit_card,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(16),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty || value.length != 16) {
                          return 'Please enter a valid 16-digit card number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextFormField(
                            controller: _expiryDateController,
                            label: 'MM/YY',
                            icon: Icons.calendar_today,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(4),
                              _ExpiryDateInputFormatter(),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty || value.length != 5) {
                                return 'Invalid expiry date';
                              }
                              final parts = value.split('/');
                              final month = int.tryParse(parts[0]);
                              final year = int.tryParse(parts[1]);
                              if (month == null || month < 1 || month > 12) {
                                return 'Invalid month';
                              }
                              if (year == null || year < 24) {
                                return 'Invalid year';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextFormField(
                            controller: _cvvController,
                            label: 'CVV',
                            icon: Icons.lock,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(3),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty || value.length != 3) {
                                return 'Invalid CVV';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildDropdownFormField(
                      label: 'Card Type',
                      items: _cardTypes,
                      selectedValue: _selectedCardType,
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedCardType = newValue;
                        });
                      },
                      icon: Icons.payment,
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a card type';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [_primaryButtonColorStart, _primaryButtonColorEnd],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: _primaryButtonColorStart.withOpacity(0.4),
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _addCard,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 0,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text(
                          'Add Card',
                          style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Linked Bank Accounts', // Updated text
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Divider(color: Colors.white24, indent: 16, endIndent: 16),
            // New section to display linked bank accounts
            if (_savedBankAccounts.isNotEmpty)
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _savedBankAccounts.length,
                itemBuilder: (context, index) {
                  final account = _savedBankAccounts[index];
                  return ListTile(
                    leading: const Icon(Icons.account_balance, color: Colors.white),
                    title: Text(
                      account['bankName']!,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Account: ${account['accountNumber']!}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: const Icon(Icons.delete, color: Colors.redAccent),
                    onTap: () {
                      // Optional: Add logic to remove the bank account
                    },
                  );
                },
              ),
            // Link Bank Account Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKeyBank,
                child: Column(
                  children: [
                    _buildDropdownFormField(
                      label: 'Select Bank',
                      items: _bankNames,
                      selectedValue: _selectedBankName,
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedBankName = newValue;
                        });
                      },
                      icon: Icons.account_balance,
                      validator: (value) {
                        if (value == null) {
                          return 'Please select your bank';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _accountNumberController,
                      label: 'Account Number',
                      icon: Icons.account_balance_wallet,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty || value.length < 9) {
                          return 'Please enter a valid account number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _routingNumberController,
                      label: 'IFSC / Routing Number',
                      icon: Icons.alt_route,
                      validator: (value) {
                        if (value == null || value.isEmpty || value.length < 9) {
                          return 'Please enter a valid IFSC/Routing Number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [_primaryButtonColorStart, _primaryButtonColorEnd],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: _primaryButtonColorStart.withOpacity(0.4),
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _linkBankAccount,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 0,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Link Account', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.8)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String text = newValue.text;
    text = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length >= 2) {
      String month = text.substring(0, 2);
      if (int.tryParse(month) == null || int.parse(month) > 12 || int.parse(month) < 1) {
        return oldValue;
      }
      if (text.length > 2) {
        String year = text.substring(2);
        text = '$month/$year';
      } else {
        text = '$month/';
      }
    }
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}