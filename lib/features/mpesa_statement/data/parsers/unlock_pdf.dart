
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<PdfDocument> unlockPDF(String encryptedPDF, String password, String path) async {
  PdfDocument document = PdfDocument(
    inputBytes: await _readDocumentData(path),
    password: password,
  );

  PdfSecurity security = document.security;
  security.ownerPassword = ''; 
  security.userPassword = ''; 
  security.permissions.clear();

  List<int> bytes = document.save();
  document.dispose();
  return PdfDocument(inputBytes: bytes);
}

Future<List<int>> _readDocumentData(String path) async {
  final ByteData data = await rootBundle.load(path);
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}