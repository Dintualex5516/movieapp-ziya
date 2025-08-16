import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_app/add_edit.dart';
import 'movie.dart';

import 'movie_detail.dart';

class HomePage extends StatelessWidget {
  final box = Hive.box<Movie>('movies');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Watchlist')),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (_, Box<Movie> movies, __) {
          if (movies.isEmpty) {
            return Center(child: Text('Add movies using +'));
          }
          return Padding(
            padding: EdgeInsets.all(8),
            child: GridView.builder(
              itemCount: movies.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 0.6),
              itemBuilder: (_, idx) {
                final m = movies.getAt(idx)!;
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailPage(movie: m))),
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    color: Colors.grey[900],
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        if (m.imageUrl != null && m.imageUrl!.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              m.imageUrl!,
                              height: 100, width: double.infinity, fit: BoxFit.cover,
                              loadingBuilder: (_, c, p) => p==null ? c : Center(child: CircularProgressIndicator()),
                              errorBuilder: (_, __, ___) => Icon(Icons.broken_image, size: 80, color: Colors.white24),
                            ),
                          ),
                        SizedBox(height: 8),
                        Text(m.title,
                          style: TextStyle(fontSize:16,fontWeight:FontWeight.bold,
                            decoration: m.watched ? TextDecoration.lineThrough : null)),
                        if (m.note != null && m.note!.isNotEmpty)
                          Text(m.note!, style: TextStyle(fontSize:12, color:Colors.white70)),
                        SizedBox(height:4),
                        Row(children: List.generate(5, (i) =>
                          Icon(i<m.rating ? Icons.star : Icons.star_border,
                               size:20,color:Colors.yellowAccent))),
                        Spacer(),
                        Row(mainAxisAlignment:MainAxisAlignment.end, children: [
                          IconButton(icon: Icon(Icons.edit, color: Colors.orangeAccent),
                            onPressed: () async => await showDialog(
                              context:context,
                              builder: (_) => AddEditMovieDialog(movie: m))),
                          IconButton(icon: Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () => m.delete()),
                          IconButton(
                            icon: Icon(m.watched ? Icons.check_box : Icons.check_box_outline_blank,
                              color: m.watched ? Colors.green : Colors.white60),
                            onPressed: () { m.watched = !m.watched; m.save(); }),
                        ]),
                      ]),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        onPressed: () => showDialog(context: context, builder: (_) => AddEditMovieDialog()),
        child: Icon(Icons.add),
      ),
    );
  }
}

