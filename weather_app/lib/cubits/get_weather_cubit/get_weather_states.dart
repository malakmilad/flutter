import 'package:weather_app/models/Weather_Model.dart';

class WeatherState {}

class InitialState extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final WeatherModel weatherModel;
  WeatherLoaded(this.weatherModel);
}

class WeatherFailed extends WeatherState {
  final String errorMessage;
  WeatherFailed(this.errorMessage);
}
