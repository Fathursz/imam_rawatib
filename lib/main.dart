import 'package:flutter/material.dart';

List<Map<String, dynamic>> daftarImamStatus = [
  {
    "nama": "Ust. Masturi",
    "status": "Belum Konfirmasi",
  },
  {
    "nama": "Ust. Deni",
    "status": "Belum Konfirmasi",
  },
  {
    "nama": "Ust. Fathurohman",
    "status": "Belum Konfirmasi",
  },
  {
    "nama": "Ust. Nazmudin",
    "status": "Belum Konfirmasi",
  },
  {
    "nama": "Ust. Holil",
    "status": "Belum Konfirmasi",
  },
];

List<Map<String, String>> jadwalMingguan = [];

List<String> daftarImam = [
  "Ust. Masturi",
  "Ust. Deni",
  "Ust. Fathurohman",
  "Ust. Nazmudin",
  "Ust. Holil",
];
void main() {
  runApp(const ImamRawatibApp());
}

class ImamRawatibApp extends StatelessWidget {
  const ImamRawatibApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    String user = usernameController.text.trim();
    String pass = passwordController.text.trim();

    if (pass != "123456") {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Login Gagal"),
          content: Text("Password salah"),
        ),
      );
      return;
    }

    List<String> admins = [
      "alan",
      "basrudin",
    ];

    List<String> imams = [
      "masturi",
      "deni",
      "fathur",
      "nazmudin",
      "holil",
    ];

    if (admins.contains(user)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AdminDashboard(username: user),
        ),
      );
    } else if (imams.contains(user)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ImamDashboard(username: user),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Login Gagal"),
          content: Text("User tidak ditemukan"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F6B4B),
      body: Center(
        child: SizedBox(
          width: 350,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.mosque,
                    size: 80,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "IMAM RAWATIB",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      labelText: "Username",
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: login,
                      child: const Text("MASUK"),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  final String username;

  const AdminDashboard({
    super.key,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Admin"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.admin_panel_settings),
                ),
                title: Text(username),
                subtitle: const Text("Administrator"),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.people,
                              size: 40,
                              color: Colors.blue),
                          SizedBox(height: 10),
                          Text(
                            "5",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("Total Imam"),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(Icons.schedule,
                              size: 40,
                              color: Colors.orange),
                          SizedBox(height: 10),
                          Text(
                            "0",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("Belum Konfirmasi"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

           SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    icon: const Icon(Icons.calendar_month),
    label: const Text("Kelola Jadwal"),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const JadwalPage(),
        ),
      );
    },
  ),
),

const SizedBox(height: 20),

const Align(
  alignment: Alignment.centerLeft,
  child: Text(
    "Daftar Imam",
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
),
            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ust. Masturi"),
                    trailing: Chip(
                      label: Text("Belum Konfirmasi"),
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ust. Deni"),
                    trailing: Chip(
                      label: Text("Belum Konfirmasi"),
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ust. Fathurohman"),
                    trailing: Chip(
                      label: Text("Belum Konfirmasi"),
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ust. Nazmudin"),
                    trailing: Chip(
                      label: Text("Belum Konfirmasi"),
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Ust. Holil"),
                    trailing: Chip(
                      label: Text("Belum Konfirmasi"),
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

class ImamDashboard extends StatefulWidget {
  final String username;

  const ImamDashboard({
    super.key,
    required this.username,
  });

  @override
  State<ImamDashboard> createState() => _ImamDashboardState();
}

class _ImamDashboardState extends State<ImamDashboard> {
  String status = "Belum Konfirmasi";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Imam"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(widget.username),
                subtitle: const Text("Imam Rawatib"),
              ),
            ),

            const SizedBox(height: 15),

            const Card(
              child: ListTile(
                leading: Icon(Icons.mosque),
                title: Text("Jadwal Berikutnya"),
                subtitle: Text(
                  "Subuh - Senin",
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: status == "Hadir"
                  ? Colors.green.shade100
                  : status == "Berhalangan"
                      ? Colors.red.shade100
                      : Colors.orange.shade100,
              child: ListTile(
                title: Text(status),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    status = "Hadir";
                  });
                },
                icon: const Icon(Icons.check),
                label: const Text("Konfirmasi Hadir"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    status = "Berhalangan";
                  });
                },
                icon: const Icon(Icons.close),
                label: const Text("Berhalangan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  String hari = "Senin";

  String subuh = "Ust. Masturi";
  String dzuhur = "Ust. Deni";
  String ashar = "Ust. Fathurohman";
  String maghrib = "Ust. Nazmudin";
  String isya = "Ust. Holil";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kelola Jadwal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            DropdownButtonFormField<String>(
              value: hari,
              decoration: const InputDecoration(
                labelText: "Hari",
              ),
              items: [
                "Senin",
                "Selasa",
                "Rabu",
                "Kamis",
                "Jumat",
                "Sabtu",
                "Minggu",
              ]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  hari = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            buildDropdown("Subuh", subuh, (v) {
              setState(() {
                subuh = v!;
              });
            }),

            buildDropdown("Dzuhur", dzuhur, (v) {
              setState(() {
                dzuhur = v!;
              });
            }),

            buildDropdown("Ashar", ashar, (v) {
              setState(() {
                ashar = v!;
              });
            }),

            buildDropdown("Maghrib", maghrib, (v) {
              setState(() {
                maghrib = v!;
              });
            }),

            buildDropdown("Isya", isya, (v) {
              setState(() {
                isya = v!;
              });
            }),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  jadwalMingguan.add({
                    "hari": hari,
                    "subuh": subuh,
                    "dzuhur": dzuhur,
                    "ashar": ashar,
                    "maghrib": maghrib,
                    "isya": isya,
                  });
                });
              },
              child: const Text("SIMPAN"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Jadwal Tersimpan",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ...jadwalMingguan.map(
              (jadwal) => Card(
                child: ListTile(
                  title: Text(jadwal["hari"] ?? ""),
                  subtitle: Text(
                    "Subuh: ${jadwal["subuh"]}\n"
                    "Dzuhur: ${jadwal["dzuhur"]}\n"
                    "Ashar: ${jadwal["ashar"]}\n"
                    "Maghrib: ${jadwal["maghrib"]}\n"
                    "Isya: ${jadwal["isya"]}",
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDropdown(
    String label,
    String value,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
        ),
        items: daftarImam
            .map(
              (imam) => DropdownMenuItem(
                value: imam,
                child: Text(imam),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}