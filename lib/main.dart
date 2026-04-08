import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Layout part 1',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Demo Layout part 1'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Map<String, dynamic>> riwayatTes = [
    {
      "judul": "TOEFL Prediction Test 1",
      "tanggal": "05 Januari 2026",
      "skor": 300
    },
    {
      "judul": "TOEFL Prediction Test 2",
      "tanggal": "30 Desember 2025",
      "skor": 350
    },
    {
      "judul": "TOEFL Prediction Test 3",
      "tanggal": "10 Desember 2025",
      "skor": 400
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Welcome,",
                      style: TextStyle(
                        color: Color(0xFF7367F0),
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "103042310062 - Putri Galuh Mandarizka",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color.fromARGB(255, 75, 75, 75),
                      ),
                    ),
                  ],
                ),
                const CircleAvatar(
                  radius: 20,
                ),
              ],
            ),

            const SizedBox(height: 30),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4839EB), Color(0xFF7367F0)],
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: const [
                  SizedBox(height: 20),
                  Text(
                    'Status tes TOEFL Anda:',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "LULUS",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Listening\n80',
                            style: TextStyle(color: Colors.white)),
                        Text('Structure\n80',
                            style: TextStyle(color: Colors.white)),
                        Text('Reading\n90',
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Riwayat Tes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: riwayatTes.length,
                itemBuilder: (context, index) {
                  final data = riwayatTes[index];

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF7367F0),
                        child: const Icon(
                          Icons.history_edu,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        data["judul"],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                      subtitle:
                          Text("Diambil pada ${data["tanggal"]}"),
                      trailing: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Text(
                            data["skor"].toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7367F0),
                            ),
                          ),
                          const Text(
                            "Total Skor",
                            style: TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}