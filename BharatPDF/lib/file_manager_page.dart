import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:BharatPDF/app_drawer.dart';
import 'package:BharatPDF/pdf_viewer_page.dart'; // Import PdfViewerPage

class FileManagerPage extends StatefulWidget {
  const FileManagerPage({super.key});

  @override
  State<FileManagerPage> createState() => _FileManagerPageState();
}

class _FileManagerPageState extends State<FileManagerPage> {
  List<PlatformFile> _pickedFiles = [];

  Future<void> _pickPdfFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      allowMultiple: true, // Allow picking multiple files
    );

    if (result != null) {
      setState(() {
        _pickedFiles.addAll(result.files); // Add new files to existing list
      });
    } else {
      // User canceled the picker
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('File picking canceled.')),
      );
    }
  }

  void _removeFile(int index) {
    setState(() {
      _pickedFiles.removeAt(index);
    });
  }

  void _openFile(PlatformFile file) {
    if (file.path != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewerPage(pdfPath: file.path!),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot open file: Path is not available.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('File Manager'),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend,
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: _pickedFiles.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Icon(
                            Icons.folder_off_outlined,
                            size: 64,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "No PDF files added yet.",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Tap 'Add PDF Files' to select files from your device.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.8),
                                ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _pickedFiles.length,
                      itemBuilder: (context, index) {
                        final file = _pickedFiles[index];
                        final fileSizeKB = (file.size / 1024).toStringAsFixed(2);

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6.0),
                          elevation: 1.5,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                          child: ListTile(
                            leading: Icon(Icons.picture_as_pdf_outlined, color: Theme.of(context).colorScheme.primary, size: 36),
                            title: Text(
                              file.name,
                              style: TextStyle(fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.onSurfaceVariant),
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              'Path: ${file.path ?? "N/A"}\nSize: $fileSizeKB KB',
                              style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7)),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.open_in_new_outlined),
                                  tooltip: 'Open File', // Updated tooltip
                                  onPressed: () => _openFile(file),
                                  color: Theme.of(context).colorScheme.secondary,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: 'Remove File',
                                  color: Theme.of(context).colorScheme.error,
                                  onPressed: () => _removeFile(index),
                                ),
                              ],
                            ),
                            onTap: () => _openFile(file),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Add PDF Files'),
              onPressed: _pickPdfFiles,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                textStyle: const TextStyle(fontSize: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
