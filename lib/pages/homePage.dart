import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/getpage');
              },
              child: Text('pindah halaman get Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/postpage');
              },
              child: Text('pindah halaman post Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/putpage');
              },
              child: Text('pindah halaman put Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/patchpage');
              },
              child: Text('pindah halaman patch Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/deletepage');
              },
              child: Text('pindah halaman delete Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/contactlistpage');
              },
              child: Text('pindah halaman contact list Page'),
            ),
          ],
        ),
      ),
    );
  }
}
