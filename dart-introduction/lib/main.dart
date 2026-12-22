// import 'package:flutter/material.dart';

import 'dart:io';

// void main() {
//   String name;
//   print('enter your name');
//   name = stdin.readLineSync()!;
//   print('hello $name');
// }
// void main() {
//   int number = 5;
//   int number2 = 10;
//   int result = number % number2;
//   print('$result');
// }
// void main() {
//   print('enter first number');
//   String number1 = stdin.readLineSync()!;
//   double n1 = double.parse(number1);
//   print('enter second number');
//   String number2 = stdin.readLineSync()!;
//   double n2 = double.parse(number2);
//   double result = n1 + n2;
//   print('$result');
// // }
// void main() {
//   //*collections
//   List<String> students = ['loka', 'malak']; //* for like array
//   Set<String> age = {'egy', 'eng'}; //*for unique values
//   Map<int, String> home = {0: 'loka'}; //* used for of you need put key
// }
// void main() {
//   List<String> names = ['loka', 'malak', 'milad'];
//   names.forEach((element) {
//     print(element);
//   });
// }
//* oop
// void main() {
//   human loka =
//       human(haircolor: 'balck', height: 175, weight: 75); //*<=(constractors)
//   // loka.haircolor = 'black';
//   loka.set(4);
//   print(loka._numberofarms);
// }

// class human {
//   double? height;
//   double? weight;
//   String? haircolor;
//   int? _numberofarms =
//       2; //* this shape fir private in dart and encapsulation in dart //
//   set numberofarms(int numberofarms) {} //*setter
//   int get numberofarms{} //*geter
//   human({haircolor, double? height, double? weight}) {
//     this.haircolor = haircolor;
//     this.height = height;
//     this.weight = weight;
//   }
//   void set(int numberofarms) {
//     if (numberofarms <= 2) {
//       print('true');
//     } else {
//       print('false');
//     }
//     this._numberofarms = numberofarms;
//   }
// }
// //*try catch
// void main() {
//   List<int> numbers = [1, 2, 3, 3, 4, 5];
//   try {
//     print(numbers[10]);
//   } on RangeError {
//     print('ss');
//   } catch (e) {
//     //*=>excpetion
//     print(e);
//   }
// }

void main() {
  football loka = football(speed: 10, numberOfGoals: 50);
  print(loka.numberOfGoals);
}

class Human {
  String? hairColor;
  double? height;
  double? width;
}

class football extends Human {
  int? speed;
  int? numberOfGoals;
  football({this.numberOfGoals, this.speed, String? haircolor});
  void run() {
    print('loka is run');
  }
}
