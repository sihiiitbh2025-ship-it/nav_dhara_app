import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math';

class RiceSimulatorPage extends StatefulWidget {
  const RiceSimulatorPage({super.key});

  @override
  State<RiceSimulatorPage> createState() => _RiceSimulatorPageState();
}

class _RiceSimulatorPageState extends State<RiceSimulatorPage> {
  // Districts & Seasons
  final Map<String, List<String>> districtSeasons = {
    "Araria": ["Kharif", "Rabi", "Autumn"],
    "Arwal": ["Kharif", "Rabi"],
    "Aurangabad": ["Kharif", "Rabi"],
    "Banka": ["Kharif", "Rabi"],
    "Begusarai": ["Kharif", "Rabi", "Summer"],
    "Bhagalpur": ["Kharif", "Rabi", "Autumn"],
    "Bhojpur": ["Kharif", "Rabi"],
    "Buxar": ["Kharif", "Rabi"],
    "Darbhanga": ["Kharif", "Rabi"],
    "Gaya": ["Kharif", "Rabi"],
    "Gopalganj": ["Kharif", "Rabi"],
    "Jamui": ["Kharif", "Rabi"],
    "Jehanabad": ["Kharif", "Rabi"],
    "Kaimur": ["Kharif", "Rabi"],
    "Katihar": ["Kharif", "Rabi", "Autumn"],
    "Khagaria": ["Kharif", "Rabi"],
    "Kishanganj": ["Kharif", "Rabi", "Autumn"],
    "Lakhisarai": ["Kharif", "Rabi"],
    "Madhepura": ["Kharif", "Rabi"],
    "Madhubani": ["Kharif", "Rabi"],
    "Munger": ["Kharif", "Rabi"],
    "Muzaffarpur": ["Kharif", "Rabi"],
    "Nalanda": ["Kharif", "Rabi"],
    "Nawada": ["Kharif", "Rabi"],
    "Patna": ["Kharif", "Rabi"],
    "Purnia": ["Kharif", "Rabi", "Autumn"],
    "Rohtas": ["Kharif", "Rabi"],
    "Saharsa": ["Kharif", "Rabi"],
    "Samastipur": ["Kharif", "Rabi"],
    "Saran": ["Kharif", "Rabi"],
    "Sheikhpura": ["Kharif", "Rabi"],
    "Sheohar": ["Kharif", "Rabi"],
    "Sitamarhi": ["Kharif", "Rabi"],
    "Siwan": ["Kharif", "Rabi"],
    "Supaul": ["Kharif", "Rabi"],
    "Vaishali": ["Kharif", "Rabi"]
  };
  final List<String> districts = [];
  final List<String> panchayats = ["Panchayat A","Panchayat B","Panchayat C","Panchayat D"];

  // Responses storage
  Map<String, dynamic> responses = {};
  int currentStep = 0;

  // Chart Data
  List<FlSpot> chartData = [];
  List<String> chartLabels = [];

  @override
  void initState() {
    super.initState();
    districts.addAll(districtSeasons.keys);
    responses['district'] = districts.first;
    responses['season'] = districtSeasons[districts.first]!.first;
    responses['panchayat'] = panchayats.first;
  }

  List<Map<String, dynamic>> steps = [];

  @override
  Widget build(BuildContext context) {
    steps = [
      {
        "title": "📍 Location & Season",
        "description": "Select your district, season, and panchayat.",
        "widget": Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<String>(
              value: responses['district'],
              items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (v){
                setState(() {
                  responses['district']=v!;
                  responses['season']=districtSeasons[v]!.first;
                });
              },
              decoration: const InputDecoration(labelText: "District"),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: responses['season'],
              items: districtSeasons[responses['district']]!.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v){ setState((){ responses['season']=v!; }); },
              decoration: const InputDecoration(labelText: "Season"),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: responses['panchayat'],
              items: panchayats.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v){ setState((){ responses['panchayat']=v!; }); },
              decoration: const InputDecoration(labelText: "Panchayat"),
            ),
          ],
        )
      },
      {
        "title": "1️⃣ Soil Preparation",
        "description": "Soil preparation improves root growth and nutrient uptake.",
        "widget": DropdownButtonFormField<String>(
          value: responses['soilPrep']??"Tractor Tillage",
          items: ["Tractor Tillage","Manual Tillage","Zero Till"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
          onChanged: (v){ setState(()=>responses['soilPrep']=v); },
          decoration: const InputDecoration(labelText:"Method"),
        ),
      },
      {
        "title": "2️⃣ Seed Selection",
        "description": "Proper variety & sowing density affects yield.",
        "widget": Column(
            children:[
              DropdownButtonFormField<String>(
                value: responses['variety']??"Shweta 1121",
                items:["Shweta 1121","Samriddhi 6444","Basmati 1509"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged:(v){ setState(()=>responses['variety']=v); },
                decoration: const InputDecoration(labelText:"Variety"),
              ),
              TextFormField(
                initialValue: responses['sowingDensity']?.toString()??"",
                decoration: const InputDecoration(labelText:"Sowing Density (kg/ha)"),
                keyboardType: TextInputType.number,
                onChanged: (v)=>responses['sowingDensity']=double.tryParse(v)??0,
              )
            ]
        )
      },
      {
        "title": "3️⃣ Irrigation",
        "description": "Irrigation ensures proper water supply.",
        "widget": DropdownButtonFormField<String>(
          value: responses['irrigation']??"Flood",
          items:["Flood","Drip","SRI"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
          onChanged: (v){ setState(()=>responses['irrigation']=v); },
          decoration: const InputDecoration(labelText:"Irrigation method"),
        ),
      },
      {
        "title": "4️⃣ Fertilizer Usage",
        "description": "Proper fertilizer improves growth and grain quality.",
        "widget": TextFormField(
          initialValue: responses['fertilizer']?.toString()??"",
          decoration: const InputDecoration(labelText:"Fertilizer (kg/ha)"),
          keyboardType: TextInputType.number,
          onChanged: (v)=>responses['fertilizer']=double.tryParse(v)??0,
        ),
      },
      {
        "title": "5️⃣ Pest Control",
        "description": "Pests damage yield. Timely pesticide use is recommended.",
        "widget": TextFormField(
          initialValue: responses['pesticide']?.toString()??"",
          decoration: const InputDecoration(labelText:"Pesticide (kg/ha)"),
          keyboardType: TextInputType.number,
          onChanged: (v)=>responses['pesticide']=double.tryParse(v)??0,
        ),
      },
      {
        "title": "6️⃣ Weed Management",
        "description": "Weeds compete with rice for nutrients.",
        "widget": DropdownButtonFormField<String>(
          value: responses['weedControl']??"Manual",
          items:["Manual","Herbicide","None"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
          onChanged: (v){ setState(()=>responses['weedControl']=v); },
          decoration: const InputDecoration(labelText:"Weed Control Method"),
        ),
      },
      {
        "title": "7️⃣ Mid Growth Observations",
        "description": "Observe growth, height, and leaf color.",
        "widget": Column(
            children:[
              TextFormField(
                initialValue: responses['plantHeight']?.toString()??"",
                decoration: const InputDecoration(labelText:"Plant Height (cm)"),
                keyboardType: TextInputType.number,
                onChanged: (v)=>responses['plantHeight']=double.tryParse(v)??0,
              ),
              TextFormField(
                initialValue: responses['leafColor']?.toString()??"",
                decoration: const InputDecoration(labelText:"Leaf Color Index (1-10)"),
                keyboardType: TextInputType.number,
                onChanged: (v)=>responses['leafColor']=double.tryParse(v)??0,
              )
            ]
        )
      },
      {
        "title": "8️⃣ Disease Management",
        "description": "Monitor crop for diseases and act timely.",
        "widget": Column(
            children:[
              DropdownButtonFormField<String>(
                value: responses['diseaseObserved']??"No",
                items:["No","Yes"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged: (v){ setState(()=>responses['diseaseObserved']=v); },
                decoration: const InputDecoration(labelText:"Disease Observed?"),
              ),
              DropdownButtonFormField<String>(
                value: responses['diseaseAction']??"None",
                items:["None","Pesticide","Other"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged: (v){ setState(()=>responses['diseaseAction']=v); },
                decoration: const InputDecoration(labelText:"Action Taken"),
              ),
            ]
        )
      },
      {
        "title": "9️⃣ Weather Response",
        "description": "Adjust irrigation or protection based on weather.",
        "widget": Column(
            children:[
              DropdownButtonFormField<String>(
                value: responses['weatherIssue']??"None",
                items:["None","Excess Rain","Drought"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged: (v){ setState(()=>responses['weatherIssue']=v); },
                decoration: const InputDecoration(labelText:"Weather Issue"),
              ),
              DropdownButtonFormField<String>(
                value: responses['weatherAction']??"None",
                items:["None","Irrigation Adjusted","Protected"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged: (v){ setState(()=>responses['weatherAction']=v); },
                decoration: const InputDecoration(labelText:"Action Taken"),
              ),
            ]
        )
      },
      {
        "title": "🔟 Harvest",
        "description": "Harvest timing and method affect yield quality.",
        "widget": Column(
            children:[
              TextFormField(
                initialValue: responses['userYield']?.toString()??"",
                decoration: const InputDecoration(labelText:"Actual yield (kg/ha)"),
                keyboardType: TextInputType.number,
                onChanged: (v)=>responses['userYield']=double.tryParse(v)??0,
              ),
              DropdownButtonFormField<String>(
                value: responses['harvestMethod']??"Manual",
                items:["Manual","Machine"].map((e)=>DropdownMenuItem(value:e,child: Text(e))).toList(),
                onChanged: (v){ setState(()=>responses['harvestMethod']=v); },
                decoration: const InputDecoration(labelText:"Harvest Method"),
              ),
            ]
        )
      },
    ];

    Map<String,double> scores=calculateScores();

    return Scaffold(
      appBar: AppBar(title: const Text("🌾 Rice Farming Simulator"), backgroundColor: Colors.green.shade800,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Progress & Hint
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.green.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Text("📋 Progress", style: TextStyle(fontWeight: FontWeight.bold,fontSize:18,color: Colors.green.shade800)),
                  const SizedBox(height:10),
                  Text("Step: ${steps[currentStep]['title']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("Decision Score: ${scores['decisionScore']!.toStringAsFixed(1)}"),
                  Text("Yield Score: ${scores['yieldScore']!.toStringAsFixed(1)}"),
                  const SizedBox(height:10),
                  Text("Hint:", style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("${steps[currentStep]['description']}", style: const TextStyle(fontSize:12)),
                ],
              ),
            ),
            const SizedBox(height:20),
            LinearProgressIndicator(value: (currentStep+1)/steps.length, minHeight: 18, backgroundColor: Colors.green.shade100, color: Colors.green.shade700),
            const SizedBox(height:20),
            Text(steps[currentStep]['title'], style: const TextStyle(fontSize:20,fontWeight: FontWeight.bold)),
            const SizedBox(height:8),
            steps[currentStep]['widget'],
            const SizedBox(height:12),
            ElevatedButton(
              onPressed: nextStep,
              child: Text(currentStep==steps.length-1?"Submit":"Next"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
            ),
            const SizedBox(height:30),
            if(chartData.isNotEmpty)
              SizedBox(
                height:300,
                child: LineChart(
                  LineChartData(
                      lineBarsData:[
                        LineChartBarData(
                          spots: chartData,
                          isCurved:true,
                          color: Colors.green.shade800,
                          dotData: FlDotData(show:false),
                        )
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles:true, getTitlesWidget: (val,meta){
                          int index = val.toInt();
                          if(index<chartLabels.length) return Text(chartLabels[index], style: const TextStyle(fontSize:10));
                          return const Text('');
                        })),
                        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles:true)),
                      )
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void nextStep(){
    addChartDataForStep(steps[currentStep]['title']);
    if(currentStep<steps.length-1){
      setState(()=>currentStep++);
    }
  }

  void addChartDataForStep(String step){
    double value=0;
    switch(step){
      case "1️⃣ Soil Preparation": value=10; break;
      case "2️⃣ Seed Selection": value=10; break;
      case "3️⃣ Irrigation": value=(responses['irrigation']!=null?15:5); break;
      case "4️⃣ Fertilizer Usage": value=(responses['fertilizer']!=null?10:5); break;
      case "5️⃣ Pest Control": value=(responses['pesticide']!=null && responses['pesticide']>0 ? 10 : 5); break;
      case "6️⃣ Weed Management": value=(responses['weedControl']=="Manual"?10:(responses['weedControl']=="Herbicide"?15:5)); break;
      case "7️⃣ Mid Growth Observations":
        double height = responses['plantHeight'] ?? 0;
        double color = responses['leafColor'] ?? 0;
        value = ((height/100)*10 + color).clamp(0,20);
        break;
      case "8️⃣ Disease Management":
        bool disease = responses['diseaseObserved']=="Yes";
        value = disease ? (responses['diseaseAction']=="Pesticide"?10:5) : 15;
        break;
      case "9️⃣ Weather Response":
        String issue = responses['weatherIssue'] ?? "None";
        value = (issue=="None"?15:10);
        break;
      case "🔟 Harvest":
        double userYield = responses['userYield'] ?? 0;
        value = (userYield>0 ? min(userYield/100, 20) : 0);
        break;
      default: value=0;
    }

    chartData.add(FlSpot(chartData.length.toDouble(), value));
    chartLabels.add(step);
  }

  Map<String,double> calculateScores(){
    double decisionScore=0;
    double yieldScore=0;

    // Example simple scoring logic
    if(responses['soilPrep']=="Tractor Tillage") decisionScore+=10;
    if(responses['variety']=="Basmati 1509") decisionScore+=10;
    if(responses['irrigation']=="Flood") decisionScore+=15;
    if(responses['fertilizer']!=null && responses['fertilizer']>0) decisionScore+=5;
    if(responses['pesticide']!=null && responses['pesticide']>0) decisionScore+=5;
    if(responses['weedControl']=="Herbicide") decisionScore+=5;
    if(responses['diseaseObserved']=="No") decisionScore+=5;

    // Yield score
    double userYield = responses['userYield'] ?? 0;
    if(userYield>0){
      yieldScore = min(userYield/100, 50); // Simple mapping
    }

    decisionScore = decisionScore.clamp(0,50);
    yieldScore = yieldScore.clamp(0,50);

    return {"decisionScore":decisionScore, "yieldScore":yieldScore};
  }
}
