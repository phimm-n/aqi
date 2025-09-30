import 'package:aqi/api/api.dart';
import 'package:aqi/model/model.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  AirQuality? airQuality;
  @override
  void initState() {
    super.initState();
    loadAirQuality();
  }

  void loadAirQuality() async {
    try {
      final data = await fetchAirQuality(
        'bangkok', // location ที่ต้องการ
      );
      setState(() {
        airQuality = AirQuality.fromJson(data);
      });
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2d3250),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Air Quality Index'),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2d3250),
        ),
        backgroundColor: Color(0xFFf9b17a),
      ),
      body: Center(
        //โชว์ Loading ก่อน
        child: airQuality == null
            ? const CircularProgressIndicator(color: Colors.white)
            : Column(
                // mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  // location
                  Container(
                    height: 100,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${airQuality!.cityName}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 45,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // AQI display and desc
                  Container(
                    height: 200,
                    width: 400,
                    decoration: BoxDecoration(
                      color: Color(0xFF424769),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${airQuality!.aqi}',
                          style: TextStyle(
                            fontSize: 100,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${airQuality!.aqiDescription}',
                          style: TextStyle(fontSize: 25, color: Colors.white),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 230, // 115
                    width: 400, // 200
                    decoration: BoxDecoration(
                      color: Color(0xFF676f9d),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 10),
                          child: Text(
                            'Current Observation',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        // แถวบน
                        Expanded(
                          child: Row(
                            children: [
                              //บนซ้าย
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(
                                    left: 10,
                                    top: 10,
                                    right: 5,
                                    bottom: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Main Pollutant: ${airQuality!.dominantPollutant}',
                                      style: TextStyle(
                                        color: Color(0xFF2d3250),
                                        fontSize: 15.3,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              //บนขวา
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(
                                    left: 5,
                                    right: 10,
                                    bottom: 5,
                                    top: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Temperature: ${airQuality!.temp} °C',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // แถวล่าง
                        Expanded(
                          child: Row(
                            children: [
                              //ล่างซ้าย
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(
                                    left: 10,
                                    right: 5,
                                    top: 5,
                                    bottom: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Wind Speed: ${airQuality!.windspeed} m/s',
                                    ),
                                  ),
                                ),
                              ),
                              // ล่างขวา
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(
                                    right: 10,
                                    left: 5,
                                    top: 5,
                                    bottom: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Pressure: ${airQuality!.pressure} hPa',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
