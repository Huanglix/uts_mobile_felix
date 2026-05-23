import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

final List<Map<String, dynamic>> mahasiswa = [
  {
    "nama": "Siti Holisatun Nazwa",
    "nim": "2404030022",
    "jurusan": "Teknik Informatika",
    "gambar": "assets/images/siti.jpg",
  },
  {
    "nama": "Ade Nurul Fadhilah",
    "nim": "2404030066",
    "jurusan": "Sistem Informatika",
    "gambar": "assets/images/ade.jpg",
  },
  {
    "nama": "Fariz Arafi Utomo",
    "nim": "2404030046",
    "jurusan": "Teknik Informatika",
    "gambar": "assets/images/faris.jpg",
  },
  {
    "nama": "Nabila Rahmadanti Ednar",
    "nim": "2404030043",
    "jurusan": "Teknik Informatika",
    "gambar": "assets/images/nabila.jpg",
  },
];

class _HomePageState extends State<HomePage> {
  String selectedMenu = "mahasiswa";

  String hoverMenu = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard Mahasiswa"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.jpg"),
            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          color: Colors.white.withOpacity(0.9),

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // HEADER
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,

                      builder: (context) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(20),

                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 60,
                                    backgroundImage: AssetImage(
                                      'assets/images/profile.jpg',
                                    ),
                                  ),

                                  SizedBox(height: 20),

                                  Text(
                                    "BIODATA MAHASISWA",
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),

                                  Divider(height: 30),

                                  biodataItem("Nama", "Felix Ando Tokysia"),

                                  biodataItem("NIM", "2304030029"),

                                  biodataItem("Jurusan", "Teknik Informatika"),

                                  biodataItem("Fakultas", "Fakultas Teknik"),

                                  biodataItem("Status Mahasiswa", "Aktif"),

                                  biodataItem("Kelas", "Kelas C"),

                                  biodataItem("Email", "felix@gmail.com"),

                                  biodataItem("No HP", "082283978818"),

                                  SizedBox(height: 20),

                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                    ),

                                    onPressed: () {
                                      Navigator.pop(context);
                                    },

                                    icon: Icon(Icons.close),

                                    label: Text("Tutup"),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },

                  child: Container(
                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage(
                            'assets/images/profile.jpg',
                          ),
                        ),

                        SizedBox(width: 20),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Welcome",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),

                            Text(
                              "Felix Ando Tokysia",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Klik untuk lihat biodata",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 25),

                // MENU ICON
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    menuItem(
                      title: "Mahasiswa",
                      icon: Icons.people,
                      value: "mahasiswa",
                    ),

                    menuItem(
                      title: "Kampus",
                      icon: Icons.school,
                      value: "kampus",
                    ),

                    menuItem(
                      title: "Materi",
                      icon: Icons.book,
                      value: "materi",
                    ),
                  ],
                ),

                SizedBox(height: 25),

                // MAHASISWA
                if (selectedMenu == "mahasiswa") ...[
                  Text(
                    "Daftar Mahasiswa",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Expanded(
                    child: ListView.builder(
                      itemCount: mahasiswa.length,

                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 5,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: ListTile(
                            contentPadding: EdgeInsets.all(10),

                            leading: CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage(
                                mahasiswa[index]['gambar'],
                              ),
                            ),

                            title: Text(
                              mahasiswa[index]['nama'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            subtitle: Text(mahasiswa[index]['jurusan']),

                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.blue,
                            ),

                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => DetailPage(
                                    nama: mahasiswa[index]['nama'],
                                    nim: mahasiswa[index]['nim'],
                                    jurusan: mahasiswa[index]['jurusan'],
                                    gambar: mahasiswa[index]['gambar'],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ]
                // KAMPUS
                else if (selectedMenu == "kampus") ...[
                  Expanded(
                    child: SingleChildScrollView(
                      child: Card(
                        elevation: 5,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(20),

                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),

                                child: Image.asset(
                                  "assets/images/unis.jpg",
                                  height: 220,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              SizedBox(height: 20),

                              Text(
                                "Universitas Islam Syekh Yusuf",
                                textAlign: TextAlign.center,

                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 10),

                              Text(
                                "Kampus Teknologi dan Informatika",
                                textAlign: TextAlign.center,

                                style: TextStyle(fontSize: 18),
                              ),

                              SizedBox(height: 20),

                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                ),

                                onPressed: () {},

                                icon: Icon(Icons.location_on),

                                label: Text("Lokasi Kampus"),
                              ),

                              SizedBox(height: 10),

                              Text(
                                "https://maps.app.goo.gl/VugCd7tMarUgPB5t5",
                                textAlign: TextAlign.center,

                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ]
                // MATERI
                else if (selectedMenu == "materi") ...[
                  Text(
                    "Materi Kuliah",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 15),

                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,

                      children: [
                        materiCard("Proyek Perangkat Lunak", Icons.computer),

                        materiCard("Keamanan Jaringan", Icons.security),

                        materiCard("Strategi Algoritma", Icons.code),

                        materiCard(
                          "Mikrokontroler dan Mikroprosesor",
                          Icons.memory,
                        ),

                        materiCard(
                          "Pemrograman Platform Mobile",
                          Icons.phone_android,
                        ),

                        materiCard("Data Science", Icons.analytics),

                        materiCard("Rekayasa Perangkat Lunak", Icons.settings),
                      ],
                    ),
                  ),
                ],

                SizedBox(height: 10),

                // BUTTON ABOUT
                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,

                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(builder: (context) => AboutPage()),
                      );
                    },

                    icon: Icon(Icons.info),

                    label: Text("About App", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget menuItem({
    required String title,
    required IconData icon,
    required String value,
  }) {
    bool isSelected = selectedMenu == value;
    bool isHover = hoverMenu == value;

    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hoverMenu = value;
        });
      },

      onExit: (_) {
        setState(() {
          hoverMenu = "";
        });
      },

      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedMenu = value;
          });
        },

        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          transform: Matrix4.identity()..scale(isHover ? 1.1 : 1.0),

          child: Column(
            children: [
              Icon(icon, size: 40, color: Colors.blue),

              SizedBox(height: 5),

              Text(title),

              SizedBox(height: 5),

              AnimatedContainer(
                duration: Duration(milliseconds: 200),
                height: 3,
                width: isSelected || isHover ? 50 : 0,
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget materiCard(String judul, IconData icon) {
    return Card(
      elevation: 5,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, size: 50, color: Colors.blue),

            SizedBox(height: 15),

            Text(
              judul,
              textAlign: TextAlign.center,

              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget biodataItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ),

          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}
