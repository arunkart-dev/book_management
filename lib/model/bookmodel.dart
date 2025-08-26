class Bookmodel {
  String id;
  String bookname;
  String author;
  String? imageurl;
  String genre;

  Bookmodel({
    required this.id,
    required this.bookname,
    required this.author,
    this.imageurl,
    required this.genre,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "bookname": bookname,
      "author": author,
      "imageurl": imageurl,
      "genre": genre,
    };
  }

  factory Bookmodel.fromMap(Map<String, dynamic> map) {
    return Bookmodel(
      id: map['id'],
      bookname: map['bookname'],
      author: map['author'],
      imageurl: map['imageurl'],
      genre: map['genre'],
    );
  }
}
