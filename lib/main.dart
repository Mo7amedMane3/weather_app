import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_cubit_state.dart';
import 'package:weatherapp/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                  primarySwatch: getThemColor(
                    BlocProvider.of<GetWeatherCubit>(context)
                        .weatherModel
                        ?.weatherCondition,
                  ),
                  appBarTheme: AppBarTheme(
                    backgroundColor: getThemColor(
                      BlocProvider.of<GetWeatherCubit>(context)
                          .weatherModel
                          ?.weatherCondition,
                    ),
                  )),
              debugShowCheckedModeBanner: false,
              home: HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition.toLowerCase()) {
    case 'sunny':
      return Colors.orange;
    case 'partly cloudy':
      return Colors.yellow;
    case 'cloudy':
      return Colors.grey;
    case 'overcast':
      return Colors.blueGrey;
    case 'mist':
    case 'light showers of ice pellets':
    case 'moderate or heavy showers of ice pellets':
    case 'patchy light rain with thunder':
    case 'patchy rain possible':
      return Colors.lightGreen;
    case 'patchy snow possible':
      return Colors.lightBlue;
    case 'patchy sleet possible':
      return Colors.teal;
    case 'patchy freezing drizzle possible':
      return Colors.cyan;
    case 'thundery outbreaks possible':
      return Colors.red;
    case 'blowing snow':
    case 'blizzard':
      return Colors.blue;
    case 'fog':
    case 'freezing fog':
    case 'patchy light drizzle':
    case 'light drizzle':
      return Colors.lightBlue;
    case 'freezing drizzle':
      return Colors.blueGrey;
    case 'heavy freezing drizzle':
    case 'patchy light rain':
    case 'light rain':
      return Colors.green;
    case 'moderate rain at times':
    case 'moderate rain':
    case 'heavy rain at times':
      return Colors.deepOrange;
    case 'heavy rain':
    case 'light freezing rain':
    case 'moderate or heavy freezing rain':
    case 'light sleet':
    case 'moderate or heavy sleet':
    case 'patchy light snow':
    case 'light snow':
      return Colors.lightBlue;
    case 'patchy moderate snow':
    case 'moderate snow':
      return Colors.blue;
    case 'patchy heavy snow':
    case 'heavy snow':
    case 'ice pellets':
      return Colors.grey;
    case 'light rain shower':
      return Colors.lightGreen;
    case 'moderate or heavy rain shower':
      return Colors.green;
    case 'torrential rain shower':
    case 'light sleet showers':
    case 'moderate or heavy sleet showers':
      return Colors.teal;
    case 'light snow showers':
      return Colors.lightBlue;
    case 'moderate or heavy snow showers':
      return Colors.blue;

    case 'moderate or heavy rain with thunder':
      return Colors.red;
    case 'patchy light snow with thunder':
      return Colors.lightBlue;
    case 'moderate or heavy snow with thunder':
      return Colors.blue;
    default:
      return Colors.blue;
  }
}
