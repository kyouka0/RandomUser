import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/auth_provider.dart';
import 'package:flutter_application_1/screens/login.dart';
import 'package:flutter_application_1/widgets/signfield.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = AuthProvider();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SignUp",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Signfield(
                controller: email,
                label: "email",
                prefix: Icons.email,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter this field ";
                  }
                  return null;
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Signfield(
                controller: name,
                label: "name",
                prefix: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter this field ";
                  }
                  return null;
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Signfield(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter this field ";
                  }
                  return null;
                },
                controller: pass,
                label: "password",
                prefix: Icons.password,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Signfield(
                controller: phone,
                label: "phone",
                prefix: Icons.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter this field ";
                  }
                  return null;
                },
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.signup(
                    name.text,
                    email.text,
                    pass.text,
                    phone.text,
                  );

                  if (provider.model?.status == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                  }
                }
              },

              child: Text("SignUp"),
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
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
