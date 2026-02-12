import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DevOps Monitoring App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'DevOps Monitoring Dashboard'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double cpuUsage = 0.4;
  double ramUsage = 0.6;

  @override
  void initState() {
    super.initState();
    updateUsage();
  }

  void updateUsage() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        cpuUsage = (cpuUsage + 0.1) % 1.0;
        ramUsage = (ramUsage + 0.15) % 1.0;
      });
      updateUsage();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "DevOps Monitoring Dashboard",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // CPU CARD
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.memory, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "CPU Usage",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(value: cpuUsage),
                    const SizedBox(height: 5),
                    Text("${(cpuUsage * 100).toInt()}%"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // RAM CARD
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.storage, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          "RAM Usage",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: ramUsage,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 5),
                    Text("${(ramUsage * 100).toInt()}%"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // SERVER STATUS
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.cloud_done, color: Colors.green),
                title: const Text("Server Status"),
                subtitle: const Text("RUNNING"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
