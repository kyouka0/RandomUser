import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/auth_provider.dart';
import 'package:flutter_application_1/screens/home.dart';
import 'package:flutter_application_1/screens/signup.dart';
import 'package:flutter_application_1/widgets/textfeild.dart';

class Login extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController passsword = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = AuthProvider();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Login",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.purple,
      ),

      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: TextfeildWidget(
                controller: email,
                lable: "email",
                prefix: Icon(Icons.email),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(25.0),
              child: TextfeildWidget(
                controller: passsword,
                lable: "password",
                prefix: Icon(Icons.password),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.login(email.text, passsword.text);
                  if (provider.model?.status == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("you dont have an acount ?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signup()),
                    );
                  },
                  child: Text("SignUp"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
