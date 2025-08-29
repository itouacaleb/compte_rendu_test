import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> generatePDF() async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Center(
          child: pw.Text(
            'Code Livraison',
            style: pw.TextStyle(fontSize: 40),
          ),
        );
      },
    ),
  );

  // Obtenir le dossier pour sauvegarder le PDF
  final output = await getTemporaryDirectory();
  final file = File("${output.path}/Code_Livraison.pdf");

  await file.writeAsBytes(await pdf.save());
  print('PDF généré: ${file.path}');

  // Optionnel : ouvrir le PDF directement
  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
  );
}
