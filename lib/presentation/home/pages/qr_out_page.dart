import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/core.dart';
import 'package:flutter_absensi_app/presentation/home/pages/location_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter/services.dart';
// import 'package:location/location.dart';

class QROutPage extends StatefulWidget {
  @override
  _QROutPageState createState() => _QROutPageState();
}

class _QROutPageState extends State<QROutPage> {
  bool isScanned = false;
  String scannedData = '';
  // double? latitude;
  // double? longitude;
  double overlayLeft = 0.0;
  double overlayTop = 0.0;
  double overlayWidth = 0.0;
  double overlayHeight = 0.0;

  final MobileScannerController _scannerController = MobileScannerController();

  @override
  void initState() {
    super.initState();
    // getCurrentPosition();
  }

  void _onDetect(BarcodeCapture barcodeCapture) async {
    if (!isScanned) {
      final Barcode barcode = barcodeCapture.barcodes.first;

      setState(() {
        overlayLeft = barcode.corners.first.dx;
        overlayTop = barcode.corners.first.dy;
        overlayWidth = (barcode.corners[2].dx - barcode.corners[0].dx) + 50; // Added padding
        overlayHeight = (barcode.corners[2].dy - barcode.corners[0].dy) + 50; // Added padding
      });

      // Check if barcode corners are within overlay bounds
      bool isWithinOverlay = barcode.corners.every((point) {
        return point.dx >= overlayLeft &&
               point.dx <= overlayLeft + overlayWidth &&
               point.dy >= overlayTop &&
               point.dy <= overlayTop + overlayHeight;
      });

      if (isWithinOverlay) {
        if (barcode.rawValue == "XII PPLG 3") {
          setState(() {
            isScanned = true;
            scannedData = barcode.rawValue ?? 'Unknown data';
          });
          await _showValidQRCodeDialog(scannedData);
        } else {
          setState(() {
            isScanned = true;
          });
          await _showInvalidQRCodeDialog();
        }
      }
    }
  }

  Future<void> _showValidQRCodeDialog(String data) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('QR Code Valid'),
        content: Text('Scanned Data: $data'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
    setState(() {
      isScanned = false;
    });
  }

  Future<void> _showInvalidQRCodeDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('QR Code Invalid'),
        content: Text('QR Code is incorrect'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
    setState(() {
      isScanned = false;
    });
  }

  // Future<void> getCurrentPosition() async {
  //   try {
  //     Location location = Location();

  //     bool serviceEnabled;
  //     PermissionStatus permissionGranted;
  //     LocationData locationData;

  //     serviceEnabled = await location.serviceEnabled();
  //     if (!serviceEnabled) {
  //       serviceEnabled = await location.requestService();
  //       if (!serviceEnabled) {
  //         return;
  //       }
  //     }

  //     permissionGranted = await location.hasPermission();
  //     if (permissionGranted == PermissionStatus.denied) {
  //       permissionGranted = await location.requestPermission();
  //       if (permissionGranted != PermissionStatus.granted) {
  //         debugPrint('Location permission denied.');
  //         return;
  //       }
  //     }

  //     locationData = await location.getLocation();
  //     latitude = locationData.latitude;
  //     longitude = locationData.longitude;

  //     setState(() {});
  //   } on PlatformException catch (e) {
  //     if (e.code == 'IO_ERROR') {
  //       debugPrint(
  //           'A network error occurred trying to lookup the supplied coordinates: ${e.message}');
  //     } else {
  //       debugPrint('Failed to lookup coordinates: ${e.message}');
  //     }
  //   } catch (e) {
  //     debugPrint('An unknown error occurred: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Keluar'),
        ),
        body: Stack(
          children: [
            Positioned(
              top: 0.0,
              left: 0.0,
              width: size.width,
              height: size.height,
              child: MobileScanner(
                controller: _scannerController,
                onDetect: _onDetect,
              ),
            ),
            // Overlay box
            Positioned(
              top: overlayTop,
              left: overlayLeft,
              child: Container(
                width: overlayWidth,
                height: overlayHeight,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.red,
                    width: 3.0,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 20.0,
              left: 40.0,
              right: 40.0,
              child: Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.47),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Text(
                  isScanned ? 'QR Code Valid' : 'Scan a QR Code',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
            Positioned(
              bottom: 5.0,
              left: 0.0,
              right: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.47),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Absensi Keluar',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Kelas XII PPLG 3',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          // GestureDetector(
                          //   onTap: () {
                          //     // Navigate to location page
                          //     context.push(LocationPage(
                          //       latitude: latitude,
                          //       longitude: longitude,
                          //     ));
                          //   },
                          //   child: Icon(Icons.location_on, color: Colors.white, size: 30.0),
                          // ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            // Reverse camera functionality
                            _scannerController.switchCamera();
                          },
                          icon: Icon(Icons.flip_camera_android, size: 48.0, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () {
                            // Torch functionality
                            _scannerController.toggleTorch();
                          },
                          icon: Icon(Icons.flash_on, size: 48.0, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
