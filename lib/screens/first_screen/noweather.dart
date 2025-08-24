import 'package:depi_flutter_project/screens/first_screen/search_screen.dart';
import 'package:flutter/material.dart';

class Noweather extends StatelessWidget {
  const Noweather({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: Text("Weather App"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                (context),
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("there is no weather start", style: TextStyle(fontSize: 32)),
            SizedBox(height: 10),
            Text("search now!", style: TextStyle(fontSize: 32)),
          ],
        ),
      ),
    );
  }
}
