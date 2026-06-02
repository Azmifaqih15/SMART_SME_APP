import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/face_login_controller.dart';

class FaceLoginView extends GetView<FaceLoginController> {
  const FaceLoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFFEDF1F9); // Warna latar biru sangat muda
    const Color primaryDark = Color(0xFF0A1F44); // Warna biru tua branding
    const Color scanLineColor =
        Color(0xFF00E5FF); // Warna cyan terang untuk garis scan

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- HEADER ---
              const Icon(Icons.security_rounded, size: 48, color: Colors.black),
              const SizedBox(height: 16),
              const Text(
                "Biometric Login",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 8),
              Text(
                "Inventory AI Security",
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),

              const Spacer(),

              // --- SCANNER AREA ---
              SizedBox(
                width: 260,
                height: 260,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Bingkai Sudut (Viewfinder)
                    _buildCornerFrame(primaryDark),

                    // Ikon Wajah di Tengah
                    Icon(Icons.face_retouching_natural,
                        size: 120, color: Colors.grey[400]),

                    // Garis Pemindai (Scan Line) dengan efek Glow
                    Obx(() => controller.isScanning.value
                        ? Container(
                            width: 220,
                            height: 2,
                            decoration: BoxDecoration(
                              color: scanLineColor,
                              boxShadow: [
                                BoxShadow(
                                  color: scanLineColor.withOpacity(0.8),
                                  blurRadius: 15,
                                  spreadRadius: 3,
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink()),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // --- STATUS TEXT ---
              const Text(
                "Scanning Face...",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87),
              ),
              const SizedBox(height: 12),
              Text(
                "Verify your identity to access SME\nInfrastructure dashboards and AI-generated\ninventory forecasts.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13, color: Colors.grey[700], height: 1.5),
              ),

              const Spacer(),

              // --- BADGE AI ACTIVE ---
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue[100]?.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, size: 16, color: Colors.teal[700]),
                    const SizedBox(width: 8),
                    Text(
                      "AI-Powered Verification Active",
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal[800]),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // --- ACTION BUTTONS ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.cancelScan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("CANCEL AND USE PASSWORD",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Trouble scanning?",
                  style: TextStyle(color: Colors.teal[800], fontSize: 14),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget untuk membuat 4 sudut bingkai kamera
  Widget _buildCornerFrame(Color color) {
    double length = 40.0;
    double stroke = 4.0;
    return Stack(
      children: [
        // Sudut Kiri Atas
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: length,
            height: length,
            decoration: BoxDecoration(
              border: Border(
                  top: BorderSide(color: color, width: stroke),
                  left: BorderSide(color: color, width: stroke)),
              borderRadius:
                  const BorderRadius.only(topLeft: Radius.circular(12)),
            ),
          ),
        ),
        // Sudut Kanan Atas
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            width: length,
            height: length,
            decoration: BoxDecoration(
              border: Border(
                  top: BorderSide(color: color, width: stroke),
                  right: BorderSide(color: color, width: stroke)),
              borderRadius:
                  const BorderRadius.only(topRight: Radius.circular(12)),
            ),
          ),
        ),
        // Sudut Kiri Bawah
        Positioned(
          bottom: 0,
          left: 0,
          child: Container(
            width: length,
            height: length,
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: color, width: stroke),
                  left: BorderSide(color: color, width: stroke)),
              borderRadius:
                  const BorderRadius.only(bottomLeft: Radius.circular(12)),
            ),
          ),
        ),
        // Sudut Kanan Bawah
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: length,
            height: length,
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: color, width: stroke),
                  right: BorderSide(color: color, width: stroke)),
              borderRadius:
                  const BorderRadius.only(bottomRight: Radius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }
}
