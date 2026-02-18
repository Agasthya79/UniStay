# UniStay 🏠 - Student Accommodation Simplified

**UniStay** is a full-stack cross-platform mobile application designed to streamline the hostel discovery and booking process for students. Built with **Flutter** and powered by **Supabase**, it offers a real-time, secure, and user-friendly experience for managing student housing needs.

---

## 🚀 Key Features

* **Property Discovery**: Interactive dashboard for browsing curated student accommodations in Lucknow and beyond.
* **Live Profile Synchronization**: Real-time profile management with instant database synchronization using Supabase PostgreSQL.
* **Secure Payment Module**: Integrated payment method management featuring full CRUD capabilities and secure data handling.
* **Dynamic Authentication**: Secure user login and signup flows with persistent session management.

---

## 🛠️ Tech Stack

* **Frontend**: Flutter (Dart)
* **Backend**: Supabase (BaaS)
* **Database**: PostgreSQL (Relational Database)
* **Security**: Environment variables for API key protection (`flutter_dotenv`)

---

## 🔐 Security Best Practices

To ensure production-level security, this project implements:
* **Environment Variables**: All sensitive API keys and database URLs are stored in a `.env` file and excluded from version control via `.gitignore`.
* **Partial Data Masking**: Securely displays only non-sensitive card details (e.g., last four digits) to users.
* **PAT Authentication**: Project management and deployment utilize GitHub Personal Access Tokens (PAT) classic for secure IDE-to-GitHub synchronization.

---

## ⚙️ Local Setup Instructions

1.  **Clone the repository**:
    ```bash
    git clone [https://github.com/Agasthya79/student_accommodation.git](https://github.com/Agasthya79/student_accommodation.git)
    ```
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Configure Environment Variables**:
    * Create a `.env` file in the root directory.
    * Refer to `.env.example` and add your `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
4.  **Run the application**:
    ```bash
    flutter run
    ```

---

## 🎓 About the Developer
**Agasthya Kumar** Bachelor of Computer Applications (BCA) Student  
Shri Ramswaroop Memorial College of Engineering & Management (SRMCEM), Lucknow  
Expected Graduation: 2026
