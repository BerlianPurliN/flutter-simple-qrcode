import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() {
  runApp(MaterialApp(home: ScannerScreen()));
}

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  String? result;
  bool torchOn = false;

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner Screen'),
        actions: [
          IconButton(
            icon: Icon(torchOn ? Icons.flash_on : Icons.flash_off),
            onPressed: () {
              cameraController.toggleTorch();
              setState(() {
                torchOn = !torchOn;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              controller: cameraController,
              onDetect: (capture) {
                final barcode = capture.barcodes.first;
                if (barcode.rawValue == null) return;
                setState(() {
                  result = barcode.rawValue;
                  cameraController.stop();
                });
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: result == null
                  ? Text("Arahkan kamera ke QR code")
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Hasil Scan: $result"),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              result = null;
                              cameraController.start();
                            });
                          },
                          child: Text("Scan Lagi"),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
