import 'package:book_management/model/bookmodel.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class Addbook extends StatefulWidget {
  final Bookmodel? exitingmodel;
  const Addbook({super.key, this.exitingmodel});

  @override
  State<Addbook> createState() => _AddbookState();
}

class _AddbookState extends State<Addbook> {
  final TextEditingController _booknamecontrl = TextEditingController();
  final TextEditingController _authorctrl = TextEditingController();
  final TextEditingController _imagectrl = TextEditingController();
  final TextEditingController _genrectrl = TextEditingController();
  final uuid = Uuid();
  @override
  void initState() {
    super.initState();
    if (widget.exitingmodel != null) {
      _booknamecontrl.text = widget.exitingmodel!.bookname;
      _authorctrl.text = widget.exitingmodel!.author;
      _imagectrl.text = widget.exitingmodel?.imageurl ?? '';
      _genrectrl.text = widget.exitingmodel!.genre;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Addbook'),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('Add and edit books!', style: TextStyle(fontSize: 20)),
                  SizedBox(height: 20),
                  TextField(
                    controller: _booknamecontrl,
                    decoration: InputDecoration(
                      labelText: 'Book name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: _authorctrl,
                    decoration: InputDecoration(
                      labelText: 'Author',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: _genrectrl,
                    decoration: InputDecoration(
                      labelText: 'Genre',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: _imagectrl,
                    decoration: InputDecoration(
                      labelText: 'image url',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_booknamecontrl.text.isNotEmpty &&
                          _authorctrl.text.isNotEmpty &&
                          _genrectrl.text.isNotEmpty) {
                        final result = Bookmodel(
                          id: widget.exitingmodel?.id ?? uuid.v4(),
                          bookname: _booknamecontrl.text,
                          author: _authorctrl.text,
                          genre: _genrectrl.text,
                          imageurl:
                              _imagectrl.text.isNotEmpty
                                  ? _imagectrl.text
                                  : null,
                        );
                        Navigator.pop(context, result);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Please fill all required fields"),
                          ),
                        );
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: Size(300, 40),
                    ),
                    child: Text('Submit'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
