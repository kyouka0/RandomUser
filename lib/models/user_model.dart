class UserModel {
  final String name;
  final String email;
  final String image;
  final String city;
  final int age;

  UserModel({
    required this.name,
    required this.email,
    required this.image,
    required this.city,
    required this.age,
  });
}

class Users {
  List<UserModel> users;
  Users({required this.users});

  factory Users.fromJson(Map<String, dynamic> json) {
    List<UserModel> temp = json["results"].map<UserModel>((user) {
      return UserModel(
        name: user["name"]["first"] + user["name"]["last"],
        email: user["email"],
        image: user["picture"]["large"],
        city: user["location"]["city"],
        age: user["dob"]["age"],
      );
    }).toList();
    return Users(users: temp);
  }
}
