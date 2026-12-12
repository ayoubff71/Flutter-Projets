import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/User.dart';
import 'package:flutter_application_1/pages/home_page1.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  @override
  void dispose() {
    myController1.dispose();
    myController2.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  int count = 0;
  TextEditingController myController1 = TextEditingController();
  TextEditingController myController2 = TextEditingController();
  TextEditingController myController3 = TextEditingController();
  String nom = "";
  String email = "";
  bool isPasswordVisible = false;

  void Login() {
    User user = User(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: myController1.text,
      email: myController2.text,
      password: myController3.text,
      createdAt: DateTime.now(),
    );
  }

  void greetUser() {
    setState(() {
      nom = "HELLO , ${myController1.text}";
      email = "Email: ${myController2.text}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("App Bar"), backgroundColor: Colors.blue),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Ayoub Boublal"),
              accountEmail: Text("ayoub.boublal@usmba.ac.ma"),
              currentAccountPicture: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/apple.jpg"),
              ),
            ),

            ListTile(leading: Icon(Icons.home), title: Text("Home")),
            ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
            ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 50),
                  child: TextFormField(
                    controller: myController1,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Nom",
                      hintText: "entrer votre Nom",
                      icon: Icon(Icons.person),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () => myController1.clear(),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "champ obligatoire";
                      } else if (value.length < 3) {
                        return 'your name should contain at least 3 caracters!';
                      }
                      return null;
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 50),

                  child: TextFormField(
                    controller: myController2,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Email",
                      hintText: "entrer votre email",
                      icon: Icon(Icons.email),
                      suffixIcon: Icon(Icons.delete),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "L'email est obligatoire";
                      }

                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(value.trim())) {
                        return "Email invalide";
                      }

                      return null;
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 50),

                  child: TextFormField(
                    controller: myController3,
                    obscureText: !isPasswordVisible,

                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Password",
                      hintText: "Entrer votre password",
                      icon: Icon(Icons.password),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },

                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Le mot de passe est obligatoire";
                      }

                      if (value.length < 8) {
                        return "Au moins 8 caractères";
                      }

                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomePage1(
                              nom: myController1.text,
                              email: myController2.text,
                            ),
                          ),
                        );
                      }
                    },
                    child: Text("Login"),
                  ),
                ),
                Text(nom),
                Text(email),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
