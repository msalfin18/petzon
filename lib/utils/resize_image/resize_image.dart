// import 'dart:io';
// import 'dart:typed_data';
// import 'dart:ui';
// import 'package:image/image.dart' as img;
// import 'package:path_provider/path_provider.dart';

// Future<File> resizeImageToFixedSize(
//   File file,
//   int width,
//   int height,
// ) async {
//   // Decode image
//   final Uint8List bytes = await file.readAsBytes();
//   img.Image? image = img.decodeImage(bytes);

//   if (image == null) {
//     throw Exception('Invalid image');
//   }

//   // Force resize
//   final img.Image resized = img.copyResize(
//     image,
//     width: width,
//     height: height,
//     interpolation: img.Interpolation.average,
//   );

//   // Save file
//   final dir = await getTemporaryDirectory();
//   final output = File(
//     '${dir.path}/resized_${DateTime.now().millisecondsSinceEpoch}.jpg',
//   );

//   await output.writeAsBytes(
//     img.encodeJpg(resized, quality: 90),
//   );

//   return output;
// }
