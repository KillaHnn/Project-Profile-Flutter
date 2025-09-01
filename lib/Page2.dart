import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  Widget buildSection(String title, Widget content,
      {Color? headerColor, Color? bodyColor}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: headerColor ?? Colors.pink[100],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          // Body
          Container(
            padding: const EdgeInsets.all(12),
            color: bodyColor ?? Colors.white,
            child: content,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 245, 245, 1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black87),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('images/foto.jpeg'),
            ),
            const SizedBox(height: 10),
            const Text(
              "Aqila Hanin Nailah",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // About Section
            buildSection(
              "About",
              const Text(
                "Halo! Nama saya Aqila Hanin Nailah biasa di panggil Qila, seorang siswi SMK jurusan Pengembangan Perangkat Lunak dan Gim."
                "Saya memiliki ketertarikan di bidang Data Analysis dan Web Development dan sedang berusaha mengembangankan keterampilan melalui pembelajaran di sekolah maupun pengelaman di luar kelas.",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              headerColor: Colors.pink[100],
            ),

            // History Section
            buildSection(
              "History",
              const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, "
                "sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.\n\n"
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, "
                "sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),

            // Skill Section
            buildSection(
              "Skill",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("HTML", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("CSS", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("Javascript", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("Laravel", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("PHP", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("MySQL", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Text("Python", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                ],
              ),
              headerColor: Colors.pink[100],
              bodyColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
