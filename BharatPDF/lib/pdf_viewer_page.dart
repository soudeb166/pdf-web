import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'dart:io'; // Although path is String?, File might be needed for other operations or context

class PdfViewerPage extends StatefulWidget {
  final String pdfPath;
  const PdfViewerPage({super.key, required this.pdfPath});

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  PDFViewController? _pdfViewController;
  bool _isLoading = true;
  String? _error;

  // Extracts the file name from the path for the AppBar title
  String get _fileName => widget.pdfPath.split('/').last;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_fileName),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend, // M3 style
      ),
      body: Stack(
        children: <Widget>[
          PDFView(
            filePath: widget.pdfPath,
            enableSwipe: true,
            swipeHorizontal: false, // Vertical scrolling
            autoSpacing: false, // Use true if pages are too close or overlap
            pageFling: true, // Allows flinging to change pages
            pageSnap: true, // Snaps to page boundaries
            defaultPage: 0,
            fitPolicy: FitPolicy.BOTH, // Or FitPolicy.WIDTH / FitPolicy.HEIGHT
            preventLinkNavigation: false, // Allows opening links from PDF
            onRender: (pages) {
              if (mounted) { // Check if the widget is still in the tree
                setState(() {
                  _isLoading = false;
                });
              }
            },
            onError: (error) {
              if (mounted) {
                setState(() {
                  _error = error.toString();
                  _isLoading = false;
                });
              }
              // print(error.toString()); // For debugging
            },
            onPageError: (page, error) {
              if (mounted) {
                setState(() {
                  _error = 'Error on page $page: ${error.toString()}';
                  _isLoading = false;
                });
              }
              // print('$page: ${error.toString()}'); // For debugging
            },
            onViewCreated: (PDFViewController controller) {
              _pdfViewController = controller;
            },
            onLinkHandler: (String? uri) {
              // Handle URI linking (e.g., launch in browser)
              // print('goto uri: $uri');
            },
            onPageChanged: (int? page, int? total) {
              // Handle page changes
              // print('page change: $page/$total');
            },
          ),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Error loading PDF: $_error",
                  style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Optional: Ensure ColorSchemeBlend extension is available.
// This might already exist in other files. If not, define it or move to a common utility file.
extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
