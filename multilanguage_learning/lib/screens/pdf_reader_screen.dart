import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../widgets/translation_popup.dart';

class PdfReaderScreen extends StatefulWidget {
  final String fileName;
  final Uint8List pdfBytes;

  const PdfReaderScreen({
    super.key,
    required this.fileName,
    required this.pdfBytes,
  });

  @override
  State<PdfReaderScreen> createState() => _PdfReaderScreenState();
}

class _PdfReaderScreenState extends State<PdfReaderScreen> {
  final PdfViewerController _pdfViewerController = PdfViewerController();

  void _handleTextSelection(PdfTextSelectionChangedDetails details) {
    final text = details.selectedText;

    if (text == null || text.trim().isEmpty) {
      return;
    }

    final cleanText = text.trim();

    print("Opening popup for: $cleanText");

    showDialog(
      context: context,
      builder: (_) => TranslationPopup(
        word: cleanText,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.fileName),
      ),
      body: SfPdfViewer.memory(
        widget.pdfBytes,
        controller: _pdfViewerController,
        canShowTextSelectionMenu: false,
        onTextSelectionChanged: _handleTextSelection,
      ),
    );
  }
}