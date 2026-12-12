import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/NavBar.dart';
import 'package:flutter_application_1/pages/first-page.dart';
import 'package:flutter_application_1/pages/loginPage.dart';
import 'movies.dart';

void main() {
  runApp(const MyApp());
}

List<String> students = [
  "ayoub",
  "mouad",
  "simo",
  "walid",
  "abdillah",
  "youness",
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/Movie',
      routes: {
        '/Movie': (context) => Movie(),
        '/CounterPage': (context) => CounterPage(),
      },

      home: Movies(),

      // body: GridView.builder(
      //   itemCount: 64,
      //   //how many row you want to have
      //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //     crossAxisCount: 4,
      //   ),
      //   itemBuilder: (context, index) =>
      //       Container(color: Colors.green, margin: EdgeInsets.all(2)),
      // ),
      // body: ListView.builder(
      //   itemCount: students.length,
      //   itemBuilder: (context, index) =>
      //       ListTile(title: Text(students[index])),
      // ),
      // body: ListView(
      //   children: [
      //     Container(
      //       height: 800,
      //       width: 200,
      //       padding: EdgeInsets.symmetric(vertical: 30, horizontal: 40),
      //       decoration: BoxDecoration(
      //         color: Colors.green,
      //         borderRadius: BorderRadius.circular(20),
      //       ),
      //       child: Text("BOX1"),
      //     ),
      //     Container(
      //       width: 200,
      //       height: 800,
      //       decoration: BoxDecoration(
      //         color: Colors.blue,
      //         borderRadius: BorderRadius.circular(25),
      //       ),
      //       padding: EdgeInsets.all(25),
      //       child: Icon(Icons.favorite_outline, color: Colors.red),
      //     ),
      //   ],
      // ),
    );
  }
}
