import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(
//     home: Center(
//       child: Text('hello'),
//     ),
//   ));
// }
void main() {
  runApp(Hello());
}

// class Hello extends StatelessWidget {
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {},
//         ),
//         appBar: AppBar(
//           title: Text('first'),
//         ),
//         body: Center(
//           child: Text('loka'),
//         ),
//       ),
//     );
//   }
// }
// class Hello extends StatelessWidget {
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Center(
//             child: Container(
//           color: Colors.indigo,
//           height: 60,
//           width: 100,
//           child: Center(
//             child: Text('loka'),
//           ),
//         )),
//       ),
//     );
//   }
// }

class Hello extends StatelessWidget {
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              color: Colors.indigo,
              height: 60,
              width: 200,
              child: Center(
                child: Text('loka'),
              ),
            ),
            Container(
              color: Colors.amber,
              height: 60,
              width: 100,
              child: Center(
                child: Text('loka'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
