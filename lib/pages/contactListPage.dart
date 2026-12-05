import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/model_contact.dart';

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  late Future<List<Contacts>> futureContacts;

  Future<List<Contacts>> getData() async {
    var res = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b'},
    );
    var data = jsonDecode(res.body);
    return (data['data'] as List)
        .map((json) => Contacts.fromJson(json))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    futureContacts = getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact List')),
      body: FutureBuilder<List<Contacts>>(
        future: futureContacts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final contacts = snapshot.data ?? [];
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              var contact = contacts[index];
              return ListTile(
                title: Text(contact.fullName),
                subtitle: Text(contact.email),
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(contact.avatar),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
