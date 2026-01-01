import 'package:weatherapp/models/weather_model.dart';

class WeatherState {}

class WeatherInitialstate extends WeatherState {}

class Weatherloadedstate extends WeatherState {
  Weatherloadedstate(WeatherModel weatherModel);
}

class WeatherFailurstate extends WeatherState {
  WeatherFailurstate(String string);
}
