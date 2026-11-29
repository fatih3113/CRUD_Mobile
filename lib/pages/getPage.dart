import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetPage extends StatefulWidget {
  @override
  State<GetPage> createState() => _GetPageState();
}

class _GetPageState extends State<GetPage> {
  String? text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Get Page')),
      body: Center(
        child: Column(
          children: [
            Text('Data: $text'),
            ElevatedButton(
              onPressed: () async {
                try {
                  var res = await http.get(
                    Uri.parse('https://reqres.in/api/users/1'),
                    headers: {
                      'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b',
                    },
                  );

                  print('STATUS: ${res.statusCode}');
                  print('BODY: ${res.body}');

                  var data = jsonDecode(res.body);
                  print(data['data']['first_name']);

                  setState(() {
                    text =
                        '${data['data']['first_name']} - ${data['data']['last_name']}';
                  });
                } catch (e) {
                  print('ERROR: $e');
                  setState(() {
                    text = 'Error: $e';
                  });
                }
              },
              child: Text('Get Data'),
            ),
          ],
        ),
      ),
    );
  }
}
