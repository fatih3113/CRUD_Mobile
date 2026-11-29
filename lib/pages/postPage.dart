import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class PostPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('post')),
      body: Center(
        child: Column(
          children: [
            Text('Post Data'),

            TextField(
              decoration: InputDecoration(hintText: 'Name'),

              controller: nameController,
            ),

            TextField(
              decoration: InputDecoration(hintText: 'Job'),
              controller: jobController,
            ),

            ElevatedButton(
              onPressed: () async {
                var res = await http.post(
                  Uri.parse('https://reqres.in/api/users'),
                  headers: {
                    'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b',
                    'Content-Type': 'application/json',
                  },
                  body: jsonEncode({
                    'name': nameController.text,
                    'job': jobController.text,
                  }),
                );

                var data = res.body;
                print(data);
              },
              child: Text('Post Data'),
            ),
          ],
        ),
      ),
    );
  }
}
