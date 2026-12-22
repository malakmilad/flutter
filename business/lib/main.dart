import 'package:flutter/material.dart';

void main() {
  runApp(const BusinessApp());
}

// class BusinessApp extends StatelessWidget {
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.blue[300],
//         body: Column(children: [
//           CircleAvatar(
//             backgroundColor: Colors.white,
//             radius: 100,
//             child: CircleAvatar(
//               radius: 90,
//               child: Image(image: AssetImage('images/pngegg.png')),
//             ),
//           )
//         ]),
//       ),
//     );
//   }
// }
class BusinessApp extends StatelessWidget {
  const BusinessApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue[300],
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white,
              radius: 135,
              child: CircleAvatar(
                radius: 130,
                child: Image(image: AssetImage('images/pngegg.png')),
              ),
            ),
            const Text(
              'malak milad',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontFamily: 'CroissantOne',
              ),
            ),
            const Text(
              'laravel developer',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontFamily: 'CroissantOne',
              ),
            ),
            const Divider(
              color: Colors.white,
              thickness: 2,
              indent: 60,
              endIndent: 60,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 60,
                child: const Row(
                  children: [
                    Spacer(flex: 1),
                    Icon(
                      Icons.phone,
                      size: 32,
                      color: Colors.red,
                    ),
                    Spacer(flex: 1),
                    Text(
                      '01224966391',
                      style: TextStyle(fontSize: 24),
                    ),
                    Spacer(flex: 10)
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 60,
                child: const Row(
                  children: [
                    Spacer(flex: 1),
                    Icon(
                      Icons.mail,
                      size: 32,
                      color: Colors.red,
                    ),
                    Spacer(flex: 1),
                    Text(
                      'malakmilad202@gmail.com',
                      style: TextStyle(fontSize: 24),
                    ),
                    Spacer(flex: 2)
                  ],
                ),
              ),
            ),
            const Card(
              child: ListTile(
                leading: Icon(
                  Icons.phone,
                ),
                iconColor: Colors.red,
                title: Text('ssss'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
