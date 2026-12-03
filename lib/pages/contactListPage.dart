import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class ContactListPage extends StatelessWidget {
  List<Contact> contacts = [];
  getData() async {
    var res = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b'},
    );
    var data = jsonDecode(res.body);
    contacts = List<Contact>.from(
      data['data'].map((json) => Contact.fromJson(json)),
    );
    print('Contacts: $contacts');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact List')),
      body: FutureBuilder(
        future: getData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                var contact = contacts[index];
                return ListTile(
                  title: Text(contact.fullName),
                  subtitle: Text(contact.email),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(contact['avatar']),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
