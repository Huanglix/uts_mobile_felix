import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About App"), backgroundColor: Colors.blue),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(Icons.mobile_friendly, size: 100, color: Colors.blue),

              SizedBox(height: 20),

              Text(
                "Aplikasi UTS Pemrograman Mobile",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20),

              Text(
                "Tugas ini dibuat untuk menyelesaikan tugas UTS Pemrograman Platform Mobile yang dosen pengampunya Pak Doni Prastyo S.Kom., M.Kom.",
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 25),

              Text(
                "Dibuat Oleh:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text("Felix Ando Tokysia", style: TextStyle(fontSize: 18)),

              Text("Teknik Informatika", style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
