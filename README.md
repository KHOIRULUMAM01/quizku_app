Deskripsi Aplikasi :
Quizku adalah aplikasi kuis berbasis Flutter yang memungkinkan pengguna mengerjakan kuis berdasarkan kategori tertentu, sementara admin dapat mengelola kategori dan kuis. Aplikasi ini menggunakan Firebase Firestore sebagai backend database dan state management bawaan Flutter (StatefulWidget dan setState).


Aplikasi memiliki dua peran yaitu :
Admin: Mengelola kategori dan kuis (CRUD)
User: Mengerjakan kuis dan melihat hasil

// Admin
home: AdminHomeScreen();

// User
home: HomeScreen();


Catatan: 
Autentikasi belum diimplementasikan. Perpindahan role dilakukan dengan mengatur halaman awal di main.dart.

Fitur Aplikasi
User :
1. Melihat daftar kategori kuis
2. Mencari kategori
3. Melihat daftar kuis per kategori
4. Mengerjakan kuis dengan timer
5. Melihat hasil kuis dan analisis jawaban

Admin:
1. Menambah kategori
2. Mengedit kategori
3. Menghapus kategori
4. Menambah kuis
5. Mengedit kuis
6. Menghapus kuis
7. Melihat dashboard statistik

Screenshot Demo:
User – Home (Daftar Kategori)
![User Home](screenshot/user_home.png)
User – Quiz Play
![Quiz Play](screenshot/quiz_play.png)
User – Quiz Result
![Quiz Result](screenshot/quiz_result.png)
Admin – Dashboard
![Admin Dashboard](screenshot/admin_home.png)
Admin – Manage Categories
![Manage Categories](screenshot/categeoris_manage.png)
Admin – Manage Quiz
![Manage Quiz](screenshot/quiz_manage.png)

APK Release: https://drive.google.com/file/d/1I6zPpkERFntc42HgBAeqMluIAwfzgn6O/view?usp=sharing

Cara Menjalankan Aplikasi :
Flutter SDK ≥ 3.9.2
Android Studio / VS Code
Emulator atau perangkat Android
Firebase Project aktif


Database Schema (Firebase Firestore)
1. Collection: categories
{
  "name": "Science",
  "description": "Science related quizzes",
  "createdAt": "Timestamp"
}

Collection: quizzes
2. Digunakan untuk menyimpan data kuis dan pertanyaan.
{
  "title": "Basic Science Quiz",
  "categoryId": "category_doc_id",
  "timeLimit": 10,
  "questions": [
    {
      "text": "What is H2O?",
      "options": ["Water", "Oxygen", "Hydrogen", "Helium"],
      "correctOptionIndex": 0
    }
  ],
  "createdAt": "Timestamp"
}

API Documentation:
1. Create Data (Tambah Kuis)
_firestore.collection("quizzes").doc(id).set(data);

2. Read Data (Ambil Kuis)
_firestore.collection("quizzes")
    .where("categoryId", isEqualTo: id)
    .get();

3. Update Data (Edit Kuis)
_firestore.collection("quizzes")
    .doc(id)
    .update(data);

4. Delete Data (Hapus Kuis)
_firestore.collection("quizzes")
    .doc(id)
    .delete();


State Management
Aplikasi ini menggunakan state management bawaan Flutter, yaitu:
1. StatefulWidget
2. setState()