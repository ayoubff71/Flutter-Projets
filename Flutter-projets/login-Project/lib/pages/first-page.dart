import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class Movie extends StatefulWidget {
  const Movie({super.key});

  @override
  _MovieState createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  bool isPassVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login To The Page"),
        actions: [Icon(Icons.settings)],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(decoration: BoxDecoration(
              color: Colors.blueAccent,
            ),child: Text("Menu"),),
            ListTile(
              leading: IconButton(onPressed: (){
                Navigator.pushNamed(context , '/CounterPage');
              } , icon: Icon(Icons.login)),
              title: Text("Login"),
              
            ),
          ],
        ),
      ),
      
    );
  }
}
