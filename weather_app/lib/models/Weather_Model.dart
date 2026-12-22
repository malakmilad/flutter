class WeatherModel {
  String cityName;
  DateTime date;
  String? image;
  double maxtemp;
  double mintemp;
  double temp;
  String status;
  WeatherModel({
    required this.cityName,
    required this.date,
    this.image,
    required this.maxtemp,
    required this.mintemp,
    required this.temp,
    required this.status,
  });
  factory WeatherModel.fromjson(json) {
    return WeatherModel(
      cityName: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      maxtemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      mintemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      status: json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}
