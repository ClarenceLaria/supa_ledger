
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<PdfDocument> unlockPDF(String password, String path) async {
  final List<int> pdfBytes = await File(path).readAsBytes();

  final PdfDocument document = PdfDocument(
    inputBytes: pdfBytes,
    password: password,
  );

  PdfSecurity security = document.security;
  security.ownerPassword = ''; 
  security.userPassword = ''; 
  security.permissions.clear();

  List<int> unlockedBytes = await document.save();
  document.dispose();
  return PdfDocument(inputBytes: unlockedBytes);
}

Future<List<int>> _readDocumentData(String path) async {
  final ByteData data = await rootBundle.load(path);
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}