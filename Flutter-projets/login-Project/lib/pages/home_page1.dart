import 'package:flutter/material.dart';

class HomePage1 extends StatefulWidget {
  final String nom;
  final String email;

  const HomePage1({
    super.key,
    required this.nom,
    required this.email,
  });

  @override
  State<HomePage1> createState() => _HomePage1State();
}

class _HomePage1State extends State<HomePage1> {
 
  bool isAuthenticated = false;

  

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HOME PAGE")),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.nom),
              accountEmail: Text(widget.email),
              currentAccountPicture: CircleAvatar(
                radius: 50,
                child: Text(widget.nom.isNotEmpty ? widget.nom[0].toUpperCase() : "?"),
              ),
            ),
            ListTile(
              title: Text("Logout"),
              leading: IconButton(onPressed: (){Navigator.pop(context);Navigator.pop(context);}, icon: Icon(Icons.logout)),
            )
          ],
        ),
      ),
      body: Center(
        child: Text("WELCOME: ${widget.nom}"),
      ),
    );
  }
}
