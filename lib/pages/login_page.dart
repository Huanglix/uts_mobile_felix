import 'dart:math';
import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

  int yesClickCount = 0;
  double yesTop = 100;
  double yesLeft = 100;
  Random random = Random();

  // ── OTP ──────────────────────────────────────────────────────────────────
  String _generatedOtp = '';
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());

  String _generateOtp() {
    return '013579';
  }

  void _showOtpVerification(BuildContext context) {
    _generatedOtp = _generateOtp();
    for (var c in _otpControllers) {
      c.clear();
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Column(
                children: [
                  Icon(Icons.security, size: 48, color: Colors.blue),
                  SizedBox(height: 8),
                  Text(
                    "Verifikasi 2 Langkah",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Kode OTP telah dikirim ke perangkat Anda.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[700], fontSize: 13),
                    ),
                    SizedBox(height: 12),

                    // ── Instruksi OTP ────────────────────────────────────
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 16,
                            color: Colors.blue,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Masukkan kode OTP Anda",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // ── 6 kotak input OTP ─────────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(6, (i) {
                        return SizedBox(
                          width: 40,
                          height: 50,
                          child: TextField(
                            controller: _otpControllers[i],
                            focusNode: _otpFocusNodes[i],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            decoration: InputDecoration(
                              counterText: '',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Colors.blue,
                                  width: 2,
                                ),
                              ),
                            ),
                            onChanged: (val) {
                              if (val.isNotEmpty && i < 5) {
                                FocusScope.of(
                                  context,
                                ).requestFocus(_otpFocusNodes[i + 1]);
                              } else if (val.isEmpty && i > 0) {
                                FocusScope.of(
                                  context,
                                ).requestFocus(_otpFocusNodes[i - 1]);
                              }
                            },
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 20),

                    // ── Tombol Verifikasi ─────────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          String inputOtp = _otpControllers
                              .map((c) => c.text)
                              .join();
                          if (inputOtp == _generatedOtp) {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          } else {
                            setStateDialog(() {});
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Kode OTP salah. Coba lagi!"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            for (var c in _otpControllers) {
                              c.clear();
                            }
                            FocusScope.of(
                              context,
                            ).requestFocus(_otpFocusNodes[0]);
                          }
                        },
                        child: Text(
                          "VERIFIKASI",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── "Are You Human?"
  void showHumanVerification(BuildContext context) {
    yesClickCount = 0;
    yesTop = 100;
    yesLeft = 100;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Center(
                child: Text(
                  "Verifikasi",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              content: SizedBox(
                width: 300,
                height: 220,
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      left: 40,
                      child: Text(
                        "Are You Human?",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // TOMBOL YES
                    Positioned(
                      top: yesTop,
                      left: yesLeft,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        onPressed: () {
                          if (yesClickCount < 3) {
                            setStateDialog(() {
                              yesClickCount++;
                              yesTop = random.nextDouble() * 120;
                              yesLeft = random.nextDouble() * 180;
                            });
                          } else {
                            // Lulus step 1 → lanjut ke OTP (step 2)
                            Navigator.pop(context);
                            _showOtpVerification(context);
                          }
                        },
                        child: Text("YES"),
                      ),
                    ),

                    // TOMBOL NO
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("NO"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.school, size: 100, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                "LOGIN MAHASISWA",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 30),
              TextField(
                controller: username,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
                onPressed: () {
                  if (username.text == "Huanglix" &&
                      password.text == "Huanglix2105") {
                    showHumanVerification(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Username atau Password salah")),
                    );
                  }
                },
                child: Text("LOGIN", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
