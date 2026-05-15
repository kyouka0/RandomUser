import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';

class DetailsPage extends StatelessWidget {
  final UserModel userid;
  const DetailsPage({super.key, required this.userid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Details page",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),

      body: Card(
        elevation: 5,
        shadowColor: Colors.black26,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade300, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: ClipOval(
                  child: Image.network(
                    userid.image,
                    width: 400,
                    height: 400,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.error),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Text("User Name : ${userid.name}"),
              Text("User Email : ${userid.email}"),
              Text("User Age : ${userid.age.toString()}"),
              Text("User City : ${userid.city}"),
            ],
          ),
        ),
      ),
    );
  }
}
