import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int teamAPoints = 0;
  int teamBPoints = 0;
  void addOnePointTeamA() {
    setState(() {
      teamAPoints = teamAPoints + 1;
    });
  }

  void addTwoPointTeamA() {
    setState(() {
      teamAPoints = teamAPoints + 2;
    });
  }

  void addThreePointTeamA() {
    setState(() {
      teamAPoints = teamAPoints + 3;
    });
  }

  void addOnePointTeamB() {
    setState(() {
      teamBPoints = teamBPoints + 1;
    });
  }

  void addTwoPointTeamB() {
    setState(() {
      teamBPoints = teamBPoints + 2;
    });
  }

  void addThreePointTeamB() {
    setState(() {
      teamBPoints = teamBPoints + 3;
    });
  }

  void reset() {
    setState(() {
      teamAPoints = 0;
      teamBPoints = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('points'),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 400,
                  child: Column(
                    children: [
                      const Text(
                        'Team A',
                        style: TextStyle(fontSize: 32),
                      ),
                      Text(
                        '$teamAPoints',
                        style: TextStyle(fontSize: 32),
                      ),
                      ElevatedButton(
                        child: Text('add 1 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addOnePointTeamA,
                      ),
                      ElevatedButton(
                        child: Text('add 2 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addTwoPointTeamA,
                      ),
                      ElevatedButton(
                        child: Text('add 3 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addThreePointTeamA,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 500,
                  child: VerticalDivider(
                    color: Colors.black,
                    thickness: 1,
                    endIndent: 100,
                    indent: 50,
                  ),
                ),
                SizedBox(
                  height: 400,
                  child: Column(
                    children: [
                      const Text(
                        'Team B',
                        style: TextStyle(fontSize: 32),
                      ),
                      Text(
                        '$teamBPoints',
                        style: TextStyle(fontSize: 32),
                      ),
                      ElevatedButton(
                        child: Text('add 1 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addOnePointTeamB,
                      ),
                      ElevatedButton(
                        child: Text('add 2 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addTwoPointTeamB,
                      ),
                      ElevatedButton(
                        child: Text('add 3 point'),
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        onPressed: addThreePointTeamB,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ElevatedButton(
              child: Text('reset'),
              style: ElevatedButton.styleFrom(
                primary: Colors.green,
              ),
              onPressed: reset,
            ),
          ],
        ),
      ),
    );
  }
}
