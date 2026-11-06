import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<String> extractText(PdfDocument unlockedPdf) async {
  PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

  String text = extractor.extractText();
  return text;
}