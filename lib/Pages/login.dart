import 'package:first_app/Pages/myHomePage.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userController = TextEditingController();
  final passwordController = TextEditingController();
  var showPassword = true;
  void _login() {
    String username = userController.text.trim();
    String password = passwordController.text;

    if ((username == "3ii" || username == "Adama" || username == "Moussa") &&
        password == "3ii") {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => MyHomePage(title: 'Bonjour $username'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Nom d'utilisateur ou mot de passe incorrect"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    userController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Center(child: Container(child: const Icon(Icons.person, size: 100))),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: userController,
              decoration: InputDecoration(
                label: const Text("Nom d'utilisateur : "),
                hintText: "Votre nom d'utilisateur",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.all(10),

            child: TextField(
              controller: passwordController,
              obscureText: showPassword,
              decoration: InputDecoration(
                suffixIcon: InkWell(
                  onTap: () {
                    showPassword = !showPassword;
                    setState(() {});
                  },
                  child: Icon(
                    showPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
                label: const Text("Mot de passe : "),
                hintText: "Votre mot de passe",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          // const SizedBox(height: 5),
          ElevatedButton(onPressed: _login, child: const Text("Connexion")),
        ],
      ),
    );
  }
}
