import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/details_page.dart';

class UserWidget extends StatelessWidget {
  final UserModel user;
  const UserWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsPage(userid: user)),
      ),

      child: Card(
        elevation: 5,
        child: ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(user.image)),
          title: Text(user.name),
          subtitle: Text(user.email),
        ),
      ),
    );
  }
}
