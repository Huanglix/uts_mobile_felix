import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nama;
  final String nim;
  final String jurusan;
  final String gambar;

  DetailPage({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Mahasiswa"),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              CircleAvatar(radius: 70, backgroundImage: NetworkImage(gambar)),

              SizedBox(height: 20),

              Text(
                nama,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text("NIM: $nim", style: TextStyle(fontSize: 20)),

              SizedBox(height: 10),

              Text(jurusan, style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
