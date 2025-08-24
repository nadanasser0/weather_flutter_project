import 'package:depi_flutter_project/models/weather_model.dart';
import 'package:dio/dio.dart';

class WeatherServices {
final Dio dio;
WeatherServices({required this.dio});


Future<WeatherModel> getWeatherInfo() async {

try {
  var response = await dio.get("http://api.weatherapi.com/v1/current.json?key=5b6fd13ce73342a48c9192138252408&q=egypt&aqi=no");
  Map<String, dynamic> jsonData = response.data;
  
  
  String name = jsonData["location"]["name"];
  String country = jsonData["location"]["country"];
  String time = jsonData["location"]["localtime"];
  String temp = jsonData["current"]["temp_c"].toString();
  
  
  WeatherModel wheatherModel=
  WeatherModel(
   name: name,
   country: country,
   time: time,
   temp: temp);
  
  print(jsonData);
  print(wheatherModel);
  
  
  return wheatherModel;
} on Exception catch (e) {
 print("Error fetching weather data: $e");
 rethrow;
}

}}