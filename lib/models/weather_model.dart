import 'package:dio/dio.dart';

class WeatherModel {
final String name ;
final String country;
final String time;
final String temp;
// final String icon;


WeatherModel(

{
required this.name,
required this.country,
required this.time,
required this.temp});

}