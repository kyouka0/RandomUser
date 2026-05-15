import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/user_proovider.dart';
import 'package:flutter_application_1/widgets/user_widget.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page ")),

      body: Consumer<UserProovider>(
        builder: (context, provider, child) {
          final userList = provider.users?.users;
          if (userList == null) {
            provider.getUsers();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: userList.length,
              itemBuilder: (context, index) =>
                  UserWidget(user: userList[index]),
            );
          }
        },
      ),
    );
  }
}
