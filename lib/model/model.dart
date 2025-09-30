class AirQuality {
  final String cityName;
  final int aqi;
  final String dominantPollutant;
  final String aqiDescription;
  final double? temp;       
  final double? windspeed;  
  final double? pressure;  

  AirQuality({
    required this.cityName,
    required this.aqi,
    required this.dominantPollutant,
    required this.aqiDescription,
    this.temp,
    this.windspeed,
    this.pressure,
  });

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final iaqi = data['iaqi'] ?? {};                
    final int aqiValue = data['aqi'] ?? -1;         
    final String description = _getAqiDescription(aqiValue);

    return AirQuality(
      cityName: data['city']['name'],
      aqi: aqiValue,
      dominantPollutant: data['dominentpol'] ?? '-',
      aqiDescription: description,
      temp: iaqi['t']?['v']?.toDouble(),            
      windspeed: iaqi['w']?['v']?.toDouble(),
      pressure: iaqi['p']?['v']?.toDouble(),        
    );
  }

  static String _getAqiDescription(int aqi) {
    if (aqi < 0) return "AQI Failed";
    if (aqi <= 50) return "Good";
    if (aqi <= 100) return "Moderate";
    if (aqi <= 150) return "Unhealthy for Sensitive Groups";
    if (aqi <= 200) return "Unhealthy";
    if (aqi <= 300) return "Very Unhealthy";
    return "Hazardous";
  }
}


