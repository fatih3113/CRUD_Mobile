import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PatchPage extends StatefulWidget {
  @override
  State<PatchPage> createState() => _PatchPageState();
}

class _PatchPageState extends State<PatchPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController jobController = TextEditingController();
  String? text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Patch Page')),
      body: Center(
        child: Column(
          children: [
            Text('Patch Data'),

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
                try {
                  var res = await http.patch(
                    Uri.parse('https://reqres.in/api/users/2'),
                    headers: {
                      'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b',
                      'Content-Type': 'application/json',
                    },
                    body: jsonEncode({
                      'name': nameController.text,
                      'job': jobController.text,
                    }),
                  );

                  print('STATUS: ${res.statusCode}');
                  print('BODY: ${res.body}');

                  var data = jsonDecode(res.body);

                  setState(() {
                    text = '${data['name']} - ${data['job']} (${data['updatedAt']})';
                  });
                } catch (e) {
                  print('ERROR: $e');
                  setState(() {
                    text = 'Error: $e';
                  });
                }
              },
              child: Text('Patch Data'),
            ),

            Text('Result: $text'),
          ],
        ),
      ),
    );
  }
}