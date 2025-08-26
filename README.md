# 📚 Book Management App  

A Flutter application to manage your personal book collection.  
You can **add, edit, delete, search, and filter books** by genre. Data is stored locally using **SQLite** with `sqflite` package.  

---

## 🚀 Features  
- Add new books with **title, author, genre, and image URL**  
- Edit existing book details  
- Delete books  
- Search books by name, author, or genre  
- Filter books by genre using **ChoiceChips**  
- Local database persistence using **SQLite**  
- Favorites page (WIP)  

---

## 🛠️ Tech Stack  
- [Flutter](https://flutter.dev)  
- [Dart](https://dart.dev)  
- [sqflite](https://pub.dev/packages/sqflite)  
- [path](https://pub.dev/packages/path)  

---

## 📂 Project Structure  

lib  
│  
├── model  
│   └── bookmodel.dart       # Book model class  
│  
├── screens  
│   ├── homescreen.dart      # Main screen with list, search, filter  
│   ├── addbook.dart         # Add/Edit book form  
│   └── favourites.dart      # Favorites screen  
│  
└── services  
    └── dbhelper.dart        # SQLite helper  
