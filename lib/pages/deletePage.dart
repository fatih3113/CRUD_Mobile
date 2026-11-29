import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeletePage extends StatefulWidget {
  @override
  State<DeletePage> createState() => _DeletePageState();
}

class _DeletePageState extends State<DeletePage> {
  String? text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Delete Page')),
      body: Center(
        child: Column(
          children: [
            Text('Delete Data'),

            ElevatedButton(
              onPressed: () async {
                try {
                  var res = await http.delete(
                    Uri.parse('https://reqres.in/api/users/2'),
                    headers: {
                      'x-api-key': 'reqres_a53d7deaee7d4bc9b69558e655b0e91b',
                    },
                  );

                  print('STATUS: ${res.statusCode}');

                  setState(() {
                    // reqres mengembalikan 204 (No Content) kalau berhasil
                    if (res.statusCode == 204) {
                      text = 'Data berhasil dihapus';
                    } else {
                      text = 'Gagal, status: ${res.statusCode}';
                    }
                  });
                } catch (e) {
                  print('ERROR: $e');
                  setState(() {
                    text = 'Error: $e';
                  });
                }
              },
              child: Text('Delete Data'),
            ),

            Text('Result: $text'),
          ],
        ),
      ),
    );
  }
}