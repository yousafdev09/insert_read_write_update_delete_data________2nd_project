import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
class AddUser extends StatefulWidget {
  const AddUser({super.key});

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  final dbReference = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add User'),
      centerTitle: true,
      ),
      body: Column(children: [
        TextFormField(
           controller: name,
          decoration: InputDecoration(
            hintText: 'Name'
          ),
        ),

        TextFormField(
          controller: email,
          decoration: InputDecoration(
              hintText: 'Email'
          ),
        ),

        ElevatedButton(
            onPressed: () async {
           String id =   DateTime.now().microsecondsSinceEpoch.toString();
           await  dbReference.doc(id).set({
             'id' : id,
            'name': name.text,
            'email': email.text,
          });
           Navigator.pop(context);
        }, child: Text('Add Users'))
        
      ],),
    );
  }
}
