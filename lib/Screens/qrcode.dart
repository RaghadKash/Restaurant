import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class MyQrScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    //String qrData = 'http://localhost:51516/';

    final vcardData =
        'Name:Doe;John;\n'
        'TEL= 0600000000\n'
        'EMAIL:john.doe@example.com\n'
        'END:VCARD'
          // "$qrData"
    ;
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Code'),
      ),

body: Column(
  children: [
    Container(
      child:QrImageView(
        data: Uri.base.replace(host: '192.168.43.18').toString(),
  version: QrVersions.auto,
  size: 300.0,
  backgroundColor: Colors.white,
  foregroundColor: Colors.black,
  padding: const EdgeInsets.all(25.0),
)
      // QrImage(
      //
      // )
    )
  ]

),

    );
  }
}
class MainInterface extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // بيانات القائمة
    final List<String> items = List<String>.generate(20, (index) => 'Item ${index + 1}');

    return Scaffold(
      appBar: AppBar(
        title: Text('Main Interface'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
          );
        },
      ),
    );
  }
}
// import 'package:flutter/material.dart';
//
// class GenerateQRCode extends StatefulWidget {
//   const GenerateQRCode({super.key});
//
//   @override
//   GenerateQRCodeState createState() => GenerateQRCodeState();
// }
//
// class GenerateQRCodeState extends State<GenerateQRCode> {
//   TextEditingController controller = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Flutter + QR code'),
//         centerTitle: true,
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             margin: const EdgeInsets.all(20),
//             child: TextField(
//               controller: controller,
//               decoration: const InputDecoration(
//                   border: OutlineInputBorder(), labelText: 'Enter your URL'),
//             ),
//           ),
//           //This button when pressed navigates to QR code generation
//           ElevatedButton(
//               onPressed: () async {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: ((context) {
//                       return QRImage(controller);
//                     }),
//                   ),
//                 );
//               },
//               child: const Text('GENERATE QR CODE')),
//         ],
//       ),
//     );
//   }
// }