// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../model/users_model.dart';

// class UsersScreen extends StatefulWidget {
//   const UsersScreen({super.key});

//   @override
//   State<UsersScreen> createState() => _UsersScreenState();
// }

// class _UsersScreenState extends State<UsersScreen> {
//   List<User> users = [];
//   bool isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     fetchUsers();
//   }

//   Future<void> fetchUsers() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       final response = await http.get(
//         Uri.parse('https://jsonplaceholder.typicode.com/users'),
//       );

//       if (response.statusCode == 200) {
//         List<dynamic> jsonData = json.decode(response.body);
//         setState(() {
//           users = jsonData.map((e) => User.fromJson(e)).toList();
//         });
//       }
//     } catch (e) {
//       debugPrint('Error: $e');
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Users')),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: users.length,
//               itemBuilder: (context, index) {
//                 final user = users[index];
//                 return ListTile(
//                   title: Text(user.name),
//                   subtitle: Text(user.email),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:modelhandler/model/users_model.dart';
import 'package:modelhandler/controller/users_controller.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final controller = UserController();
  List<User> users = [];
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  // fetch the user 
  void loaduser() async{
    final userdata = await controller.getUsers();
    setState(() {
      users = userdata;
    });
  }

  //add user
  void addUser() async{
    if(nameController.text.isEmpty || emailController.text.isEmpty){
      return;
    }else{
      final user = User(name: nameController.text, email: emailController.text);
      await controller.addUser(user);
      nameController.clear();
      emailController.clear();
      loaduser();
    }
  }

  //delete user
  void deleteUser(int id) async{
    await controller.deleteUser(id);
    loaduser();
  }

  //init state
  @override
  void initState() {
    super.initState();
    loaduser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //form
          //name
          TextField(
            controller: nameController, 
            decoration: const InputDecoration(labelText: 'Enter Your Name')
            ),
          //email
          TextField(
            controller: emailController, 
            decoration: const InputDecoration(labelText: 'Enter Your Email')
            ),
          //button
          ElevatedButton(onPressed: (){
            addUser();
          }, child: Text("Add User")
            ),
          //list of users
             Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    title: Text(user.name),
                    subtitle: Text(user.email),
                    trailing: IconButton(
                      onPressed: (){
                        deleteUser(user.id!); 
                      },
                      icon: const Icon(Icons.delete),
                      ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}