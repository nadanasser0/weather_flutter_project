import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:  Text("Search City"),
      ),
      body:
     Padding(
       padding: const EdgeInsets.symmetric(horizontal: 16),
       child: Center(
        child: TextField(
          ////////////////////////////
        onChanged: (value){
          print(value);
        },
        onSubmitted:  (value){
          print(value);
        },
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 32 , 
          horizontal: 16 , ),
          labelText: "Search",
          hintText: "Enter City Here",
          suffixIcon: Icon(Icons.search),
         border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          // borderSide: BorderSide(color: Colors.red)
         )

        ),
       )),
     )
    );
  }
}