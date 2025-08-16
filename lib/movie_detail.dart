import 'package:flutter/material.dart';
import 'movie.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;
  MovieDetailPage({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          color: Colors.grey[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: ListView(children: [
              if (movie.imageUrl != null && movie.imageUrl!.isNotEmpty)
                Image.network(movie.imageUrl!,
                  height: 200, width: double.infinity, fit: BoxFit.cover,
                  loadingBuilder: (_, c, p) => p==null?c:Center(child:CircularProgressIndicator()),
                  errorBuilder: (_,__,___)=>Icon(Icons.broken_image,size:100,color:Colors.white24)),
              SizedBox(height:12),
              Text(movie.title, style: TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
              SizedBox(height:12),
              Text(movie.note ?? 'No notes.', style: TextStyle(fontSize:16)),
              SizedBox(height:12),
              Row(children: List.generate(5,(i)=>Icon(
                i<movie.rating ? Icons.star : Icons.star_border,
                color: Colors.yellowAccent))),
              SizedBox(height:20),
              Row(children: [
                Text('Watched:',style:TextStyle(fontSize:16)),
                SizedBox(width:8),
                Icon(movie.watched? Icons.check_circle: Icons.radio_button_unchecked,
                  color: movie.watched?Colors.green:Colors.white60),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}
