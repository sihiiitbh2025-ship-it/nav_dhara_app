import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:cached_network_image/cached_network_image.dart';


class AdvancedWeatherPage extends StatefulWidget {
  const AdvancedWeatherPage({super.key});

  @override
  State<AdvancedWeatherPage> createState() => _AdvancedWeatherPageState();
}

class _AdvancedWeatherPageState extends State<AdvancedWeatherPage> {
  final TextEditingController _locationController = TextEditingController();
  String apiKey = "2e608a7af6edf85989dd4782cf1ef70a"; // replace with your key
  Map<String, dynamic>? weatherData;
  Map<String, dynamic>? forecastData;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      _fetchWeather("${pos.latitude},${pos.longitude}");
    } catch (e) {
      debugPrint("Location error: $e");
    }
  }

  Future<void> _fetchWeather(String location) async {
    setState(() => isLoading = true);

    try {
      final weatherUrl = Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?q=$location&appid=$apiKey&units=metric");
      final forecastUrl = Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$location&appid=$apiKey&units=metric");

      final weatherRes = await http.get(weatherUrl);
      final forecastRes = await http.get(forecastUrl);

      if (weatherRes.statusCode == 200 && forecastRes.statusCode == 200) {
        setState(() {
          weatherData = json.decode(weatherRes.body);
          forecastData = json.decode(forecastRes.body);
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("API Error: $e");
      setState(() => isLoading = false);
    }
  }

  Widget _buildCard({required Widget child, Color? color}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: color ?? Colors.white,
      elevation: 6,
      shadowColor: Colors.black54,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  Widget _buildCurrentWeather() {
    if (weatherData == null) return const SizedBox();
    return _buildCard(
      color: Colors.blue[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${weatherData!["name"]}",
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Text(
            "${weatherData!["weather"][0]["description"]}".toUpperCase(),
            style: const TextStyle(fontSize: 18, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text("🌡️ Temp: ${weatherData!["main"]["temp"]}°C", style: const TextStyle(fontSize: 16,color: Colors.grey)),
          Text("🤔 Feels like: ${weatherData!["main"]["feels_like"]}°C", style: const TextStyle(fontSize: 16,color: Colors.grey)),
          Text("💧 Humidity: ${weatherData!["main"]["humidity"]}%", style: const TextStyle(fontSize: 16,color: Colors.grey)),
          Text("🔽 Pressure: ${weatherData!["main"]["pressure"]} hPa", style: const TextStyle(fontSize: 16,color: Colors.grey)),
          Text("💨 Wind: ${weatherData!["wind"]["speed"]} m/s", style: const TextStyle(fontSize: 16,color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildForecast() {
    if (forecastData == null) return const SizedBox();
    List<dynamic> list = forecastData!["list"];

    return _buildCard(
      color: Colors.orange[50],
      child: SizedBox(
        height: 180,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10, // first 10 forecast entries
          itemBuilder: (context, index) {
            var item = list[index];
            var dt = DateTime.fromMillisecondsSinceEpoch(item["dt"] * 1000);
            var iconCode = item["weather"][0]["icon"];
            var temp = item["main"]["temp"].toStringAsFixed(1);
            var rainProb = (item["pop"] * 100).round(); // pop -> percentage

            return Container(
              width: 110,
              margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade200, Colors.deepOrange.shade100],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Time
                  Text(
                    DateFormat.Hm().format(dt),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weather icon (cached)
                  CachedNetworkImage(
                    imageUrl: "http://openweathermap.org/img/wn/$iconCode@2x.png",
                    width: 45,
                    height: 45,
                    placeholder: (context, url) =>
                    const CircularProgressIndicator(strokeWidth: 2),
                    errorWidget: (context, url, error) =>
                    const Icon(Icons.error, color: Colors.red),
                  ),
                  const SizedBox(height: 6),

                  // Temperature
                  Text(
                    "$temp°C",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  // Rainfall probability
                  Text(
                    "🌧️ $rainProb%",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }


  Widget _buildAgroAdvisory() {
    if (weatherData == null) return const SizedBox();
    double temp = weatherData!["main"]["temp"];
    int humidity = weatherData!["main"]["humidity"];

    String advice = "✅ Good farming conditions.";
    if (humidity > 80) {
      advice = "⚠️ High pest risk. Take precautions.";
    } else if (temp < 15) {
      advice = "🌱 Good time for sowing wheat.";
    }

    return _buildCard(
      color: Colors.green[100],
      child: Text(advice,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87)),
    );
  }

  Widget _buildGraph() {
    if (forecastData == null) return const SizedBox();
    List<dynamic> list = forecastData!["list"];

    List<FlSpot> spots = [];
    for (int i = 0; i < 8; i++) {
      spots.add(FlSpot(i.toDouble(), list[i]["main"]["temp"].toDouble()));
    }

    return _buildCard(
      color: Colors.lightBlue[50],
      child: SizedBox(
        height: 220,
        child: LineChart(
          LineChartData(
            backgroundColor: Colors.transparent,

            // Grid lines
            gridData: FlGridData(
              show: true,
              drawVerticalLine: true,
              drawHorizontalLine: true,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Colors.grey.withOpacity(0.2),
                  strokeWidth: 1,
                );
              },
              getDrawingVerticalLine: (value) {
                return FlLine(
                  color: Colors.grey.withOpacity(0.2),
                  strokeWidth: 1,
                );
              },
            ),

            // Border around chart
            borderData: FlBorderData(
              show: true,
              border: Border.all(
                color: Colors.grey.shade400,
                width: 1,
              ),
            ),

            // Axis titles
            titlesData: FlTitlesData(
              show: true,
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  interval: 2,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(),
                      style: TextStyle(color: Colors.black87, fontSize: 12),
                    );
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 32,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      "Day ${value.toInt()}",
                      style: TextStyle(color: Colors.black87, fontSize: 12),
                    );
                  },
                ),
              ),
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),

            // Line data
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                barWidth: 4,
                isStrokeCapRound: true,
                gradient: LinearGradient(
                  colors: [Colors.blueAccent, Colors.greenAccent],
                ),
                dotData: FlDotData(show: true),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent.withOpacity(0.3),
                      Colors.greenAccent.withOpacity(0.1)
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ],
          ),
        ),

      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("🌦️ Advanced Weather"),
        backgroundColor: Colors.blueAccent,
        elevation: 4,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _locationController,style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Enter City / Location",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => _fetchWeather(_locationController.text),
                  child: const Icon(Icons.search, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildCurrentWeather(),
            const SizedBox(height: 12),
            _buildForecast(),
            const SizedBox(height: 12),
            _buildAgroAdvisory(),
            const SizedBox(height: 12),
            _buildGraph(),
          ],
        ),
      ),
    );
  }
}
