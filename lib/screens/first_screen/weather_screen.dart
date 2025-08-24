import 'package:depi_flutter_project/models/weather_model.dart';
import 'package:depi_flutter_project/screens/first_screen/noweather.dart';
import 'package:depi_flutter_project/services/weather_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class WeatherScreen extends StatefulWidget {
const WeatherScreen({super.key});

  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  late WeatherModel weatherModel ;
  bool isLoading = true;


  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
     weatherModel = await WeatherServices(dio: Dio()).getWeatherInfo();
     isLoading = false ;
     setState(() {});
  }


  Widget build(BuildContext context) {
    return
    Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar( title: Text("Weather App")
      ,actions: [
        IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Noweather(), ));
        }, 
        icon:Icon(Icons.search)),
      ],

      ),
      body:  isLoading ? Center(child: CircularProgressIndicator()):
      Container(

        decoration: BoxDecoration(
            gradient: LinearGradient(
                      colors: [Colors.orange,Colors.orangeAccent, Colors.white],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                weatherModel.country,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
              SizedBox(height: 10),
              Text(
                "updated at ${weatherModel.time}",
                style: TextStyle( fontSize: 25),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    
                    
                      // Container(
                      //   padding: EdgeInsets.all(6),
                      //   height: 40,width: 40,
                      //   color: Colors.white,child:
                         Image.asset(
                          "lib/images/pngtree-summer-warm-sun-png-image_9062042.png",height: 50 , width: 45,
                         
                        ),
                      // ),
                    
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50.0),
                      child: Text(
                        weatherModel.temp,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                      ),
                    ),
                    Column(
                      children: [
                        Center(
                          child: Column(
                            children: [
                              Text(
                                "maxtemp : 24 ",
                                style: TextStyle(fontSize: 16),
                              ),
        
                              Text(
                                "mintemp : 12 ",
                                style: TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                "Sunny",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
