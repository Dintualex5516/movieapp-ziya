import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'movie.dart';

class AddEditMovieDialog extends StatefulWidget {
  final Movie? movie;
  AddEditMovieDialog({this.movie});
  @override
  _AddEditMovieDialogState createState() => _AddEditMovieDialogState();
}

class _AddEditMovieDialogState extends State<AddEditMovieDialog> {
  final _form = GlobalKey<FormState>();
  late String title;
  String? note;
  String? imageUrl;
  int rating = 0;
  @override
  void initState() {
    super.initState();
    title = widget.movie?.title ?? '';
    note = widget.movie?.note;
    imageUrl = widget.movie?.imageUrl;
    rating = widget.movie?.rating ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.movie != null;
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      title: Text(editing ? 'Edit Movie' : 'Add Movie'),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              initialValue: title,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(labelText:'Title',labelStyle:TextStyle(color:Colors.white70)),
              validator: (v)=>v==null||v.trim().isEmpty?'Required':null,
              onSaved:(v)=>title=v!.trim(),
            ),
            TextFormField(
              initialValue: note,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(labelText:'Note (optional)',labelStyle:TextStyle(color:Colors.white70)),
              onSaved:(v)=>note=v?.trim(),
            ),
            TextFormField(
              initialValue: imageUrl,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(labelText:'Image URL (optional)',labelStyle:TextStyle(color:Colors.white70)),
              onSaved:(v)=>imageUrl=v?.trim(),
            ),
            DropdownButtonFormField<int>(
              value: rating,
              decoration: InputDecoration(labelText:'Rating (0–5)',labelStyle:TextStyle(color:Colors.white70)),
              dropdownColor: Colors.grey[850],
              items: List.generate(6,(i)=>DropdownMenuItem(value:i,child: Text('$i ⭐',style: TextStyle(color:Colors.white)))),
              onChanged: (v)=>setState(()=>rating=v!),
              onSaved:(v)=>rating=v ?? 0,
            ),
          ]),
        ),
      ),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context), child: Text('Cancel')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          onPressed: () {
            if (_form.currentState!.validate()) {
              _form.currentState!.save();
              final box = Hive.box<Movie>('movies');
              if (editing) {
                widget.movie!
                  ..title = title
                  ..note = note
                  ..imageUrl = imageUrl
                  ..rating = rating
                  ..save();
              } else {
                box.add(Movie(title: title, note: note, imageUrl: imageUrl, rating: rating));
              }
              Navigator.pop(context);
            }
          },
          child: Text(editing ? 'Save' : 'Add',style: TextStyle(color: Colors.white),),
        )
      ],
    );
  }
}
