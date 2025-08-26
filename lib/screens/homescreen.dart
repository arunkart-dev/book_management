import 'package:book_management/model/bookmodel.dart';
import 'package:book_management/screens/addbook.dart';
import 'package:book_management/screens/favourites.dart';
import 'package:book_management/services/dbhelper.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Bookmodel> _books = [];
  final TextEditingController _searchcontroller = TextEditingController();
  String _searchquery = '';
  String _selectedgenre = 'All';

  @override
  void initState() {
    super.initState();
    loadbooks();
  }

  void loadbooks() async {
    final data = await Dbhelper.instance.getbooks();
    setState(() {
      _books = data;
    });
  }

  void addbooks(Bookmodel book){
    setState(() {
      _books.add(book);
    });
    Dbhelper.instance.insertbook(book);
    
  }

  void deletebook(int index) {
    final bookId = _books[index].id;
    setState(() {
      _books.removeAt(index);
    });

    Dbhelper.instance.deletebook(bookId);
   
  }

  void editbook(Bookmodel book) async {
    final editbook = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Addbook(exitingmodel: book)),
    );
    if (editbook != null && editbook is Bookmodel) {
      setState(() {
        final index = _books.indexWhere((e) => e.id == editbook.id);
        if (index != -1) {
          _books[index] = editbook;
        }
      });
      Dbhelper.instance.updatebook(editbook);
     
    }
  }

  @override
  Widget build(BuildContext context) {
    final genres = ["All", ..._books.map((b) => b.genre).toSet()];
    List<Bookmodel> filtredbooks =
        _books.where((book) {
          final matchesSearch =
              book.bookname.toLowerCase().contains(
                _searchquery.toLowerCase(),
              ) ||
              book.author.toLowerCase().contains(_searchquery.toLowerCase()) ||
              book.genre.toLowerCase().contains(_searchquery.toLowerCase());

          final matchesGenre =
              _selectedgenre == "All" || book.genre == _selectedgenre;

          return matchesSearch && matchesGenre;
        }).toList();
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.all(0),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Settings',
                style: TextStyle(fontSize: 28, color: Colors.white),
              ),
            ),
            ListTile(
              title: Text('Favouurites'),
              trailing: Icon(Icons.favorite),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Favourites()),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Book management'),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: _searchcontroller,
              onChanged: (value) {
                setState(() {
                  _searchquery = value;
                });
              },
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: 'Search books..',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          // Category filter chips
          if (genres.isNotEmpty)
            Container(
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: genres.length,
                itemBuilder: (context, index) {
                  final genre = genres[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ChoiceChip(
                      label: Text(genre),
                      selected: _selectedgenre == genre,
                      onSelected: (selected) {
                        setState(() {
                          _selectedgenre = genre;
                        });
                      },
                      selectedColor: Colors.blue,
                      backgroundColor: Colors.grey[200],
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color:
                            _selectedgenre == genre
                                ? Colors.white
                                : Colors.black,
                      ),
                    ),
                  );
                },
              ),
            ),

          SizedBox(height: 20),
          Expanded(
            child:
                filtredbooks.isEmpty
                    ? Center(child: Text('No books !'))
                    : ListView.builder(
                      itemCount: filtredbooks.length,
                      itemBuilder: (context, index) {
                        final book = filtredbooks[index];
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Card(
                            elevation: 4,
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundImage:
                                    (book.imageurl != null &&
                                            book.imageurl!.isNotEmpty)
                                        ? NetworkImage(book.imageurl!)
                                        : null,
                                child:
                                    (book.imageurl == null ||
                                            book.imageurl!.isEmpty)
                                        ? Icon(Icons.book)
                                        : null,
                              ),
                              title: Text(
                                book.bookname,
                                style: TextStyle(fontSize: 25),
                              ),
                              subtitle: Text(
                                "written by : ${book.author} genre is ${book.genre}",
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      deletebook(index);
                                    },
                                    icon: Icon(Icons.delete),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      editbook(book);
                                    },
                                    icon: Icon(Icons.edit),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addbook()),
          );
          if (result != null && result is Bookmodel) {
            addbooks(result);
          }
        },
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.add), SizedBox(width: 10), Text('Add book')],
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }
}
