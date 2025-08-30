import 'package:flutter/material.dart';
import 'package:BharatPDF/app_drawer.dart'; // Import AppDrawer

class OldSchoolToolsPage extends StatelessWidget {
  const OldSchoolToolsPage({super.key});

  // Helper method for consistent "Old-School" styling for buttons
  ButtonStyle _oldSchoolButtonStyle(BuildContext context, bool isDarkMode) {
    return ElevatedButton.styleFrom(
      backgroundColor: isDarkMode ? Colors.grey[700] : Colors.grey[400],
      foregroundColor: isDarkMode ? Colors.white70 : Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero, // Squared corners
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      textStyle: const TextStyle(fontFamily: 'sans-serif'), // Standard font for buttons
    );
  }

  // Helper method for section titles within cards
  Widget _buildSectionTitle(BuildContext context, String title, bool isDarkMode, {double fontSize = 20}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          fontFamily: 'serif',
          color: isDarkMode ? Colors.white70 : Colors.black87,
        ),
      ),
    );
  }

  // Helper for a generic file selection + placeholder + action button combo
  Widget _buildFileOperationUI(
    BuildContext context,
    bool isDarkMode, {
    required String operationTitle,
    required String selectFileButtonText,
    required String placeholderText,
    required String processButtonText,
    required IconData processIcon,
    List<Widget>? additionalOptions, // For extra input fields or options
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSectionTitle(context, operationTitle, isDarkMode, fontSize: 18),
        ElevatedButton.icon(
          icon: const Icon(Icons.file_upload_outlined),
          label: Text(selectFileButtonText),
          style: _oldSchoolButtonStyle(context, isDarkMode),
          onPressed: () { /* Placeholder */ },
        ),
        const SizedBox(height: 8),
        Container(
          height: additionalOptions == null ? 60 : null, // Adjust height if there are options
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            border: Border.all(color: isDarkMode ? Colors.grey[600]! : Colors.grey[400]!),
            borderRadius: BorderRadius.zero,
          ),
          alignment: Alignment.center,
          child: additionalOptions == null
                ? Text( placeholderText, style: TextStyle(color: isDarkMode ? Colors.white54 : Colors.black54), textAlign: TextAlign.center,)
                : Column(children: additionalOptions),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          icon: Icon(processIcon),
          label: Text(processButtonText),
          style: _oldSchoolButtonStyle(context, isDarkMode),
          onPressed: () { /* Placeholder */ },
        ),
      ],
    );
  }


  // --- Existing Tool Sections ---

  // UI for Merge PDF
  Widget _buildMergePdfUI(BuildContext context, bool isDarkMode) {
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildFileOperationUI(
          context,
          isDarkMode,
          operationTitle: 'Merge PDF Files',
          selectFileButtonText: 'Select PDF Files',
          placeholderText: 'Selected files will appear here',
          processButtonText: 'Merge PDFs',
          processIcon: Icons.merge_type,
        ),
      ),
    );
  }

  // UI for Split PDF
  Widget _buildSplitPdfUI(BuildContext context, bool isDarkMode) {
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildFileOperationUI(
          context,
          isDarkMode,
          operationTitle: 'Split PDF File',
          selectFileButtonText: 'Select PDF File',
          placeholderText: 'Split options (e.g., page ranges) will go here',
          processButtonText: 'Split PDF',
          processIcon: Icons.call_split,
        ),
      ),
    );
  }

  // UI for Compress PDF
  Widget _buildCompressPdfUI(BuildContext context, bool isDarkMode) {
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildFileOperationUI(
          context,
          isDarkMode,
          operationTitle: 'Compress PDF File',
          selectFileButtonText: 'Select PDF File',
          placeholderText: 'Compression settings will go here',
          processButtonText: 'Compress PDF',
          processIcon: Icons.compress,
        ),
      ),
    );
  }

  // --- New Tool Sections ---

  // UI for PDF to Office
  Widget _buildPdfToOfficeUI(BuildContext context, bool isDarkMode) {
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSectionTitle(context, 'PDF to Office', isDarkMode, fontSize: 22),
            const SizedBox(height: 8),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'PDF to Word',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Conversion options (e.g., OCR)',
              processButtonText: 'Convert to Word',
              processIcon: Icons.description_outlined, // Word icon
            ),
            const Divider(height: 32),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'PDF to Excel',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Table detection options',
              processButtonText: 'Convert to Excel',
              processIcon: Icons.table_chart_outlined, // Excel icon
            ),
            const Divider(height: 32),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'PDF to PowerPoint',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Slide conversion options',
              processButtonText: 'Convert to PowerPoint',
              processIcon: Icons.slideshow_outlined, // PowerPoint icon
            ),
          ],
        ),
      ),
    );
  }

  // UI for Organize PDF
  Widget _buildOrganizePdfUI(BuildContext context, bool isDarkMode) {
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSectionTitle(context, 'Organize PDF', isDarkMode, fontSize: 22),
            const SizedBox(height: 8),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'Reorder Pages',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Page thumbnails/list for reordering',
              processButtonText: 'Save New Order',
              processIcon: Icons.reorder_outlined,
            ),
            const Divider(height: 32),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'Delete Pages',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Page selection for deletion',
              processButtonText: 'Remove Selected Pages',
              processIcon: Icons.delete_sweep_outlined,
            ),
          ],
        ),
      ),
    );
  }

  // UI for Edit PDF Content (Watermark, Page Numbers)
  Widget _buildEditPdfContentUI(BuildContext context, bool isDarkMode) {
    final TextStyle placeholderStyle = TextStyle(color: isDarkMode ? Colors.white54 : Colors.black54, fontFamily: 'sans-serif');
    final InputDecorationTheme inputTheme = InputDecorationTheme(
      border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
      labelStyle: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, fontFamily: 'sans-serif'),
      hintStyle: placeholderStyle,
      filled: true,
      fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
    );

    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSectionTitle(context, 'Edit PDF Content', isDarkMode, fontSize: 22),
            const SizedBox(height: 8),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'Add Watermark',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Watermark applied to all pages.', // This will be part of additionalOptions
              processButtonText: 'Apply Watermark',
              processIcon: Icons.branding_watermark_outlined,
              additionalOptions: [
                Text('Watermark Options:', style: placeholderStyle),
                const SizedBox(height: 8),
                Theme(
                  data: Theme.of(context).copyWith(inputDecorationTheme: inputTheme),
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Watermark Text', hintText: 'e.g., CONFIDENTIAL'),
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontFamily: 'sans-serif'),
                  ),
                ),
                const SizedBox(height: 8),
                Text('Font, Size, Opacity (Placeholders)', style: placeholderStyle),
                // Placeholder for sliders/dropdowns
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Font: Serif', style: placeholderStyle),
                    Text('Size: 48pt', style: placeholderStyle),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('Opacity: ', style: placeholderStyle),
                    Expanded(child: Slider(value: 0.5, onChanged: (v){}, activeColor: Colors.grey[600], inactiveColor: Colors.grey[400],)),
                  ],
                )
              ],
            ),
            const Divider(height: 32),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'Add Page Numbers',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Page numbers added.', // This will be part of additionalOptions
              processButtonText: 'Add Page Numbers',
              processIcon: Icons.format_list_numbered_outlined,
              additionalOptions: [
                Text('Page Number Options:', style: placeholderStyle),
                const SizedBox(height: 8),
                // Placeholder for dropdowns
                Text('Position: Bottom Center', style: placeholderStyle),
                Text('Format: Page 1 of N', style: placeholderStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // UI for Image <> PDF Conversion
  Widget _buildImagePdfConversionUI(BuildContext context, bool isDarkMode) {
    final TextStyle placeholderStyle = TextStyle(color: isDarkMode ? Colors.white54 : Colors.black54, fontFamily: 'sans-serif');
    return Card(
      color: isDarkMode ? const Color(0xFF5a5a38) : const Color(0xFFEAE0C8),
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSectionTitle(context, 'Image <> PDF Conversion', isDarkMode, fontSize: 22),
            const SizedBox(height: 8),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'Images to PDF (JPG, PNG to PDF)',
              selectFileButtonText: 'Select Image Files',
              placeholderText: 'Selected images list.',
              processButtonText: 'Convert Images to PDF',
              processIcon: Icons.image_to_pdf_outlined, // Custom icon would be better
              additionalOptions: [
                Text('PDF Options:', style: placeholderStyle),
                const SizedBox(height: 8),
                Text('Page Size: A4', style: placeholderStyle),
                Text('Orientation: Portrait', style: placeholderStyle),
              ],
            ),
            const Divider(height: 32),
            _buildFileOperationUI(
              context, isDarkMode,
              operationTitle: 'PDF to Images (PDF to JPG/PNG)',
              selectFileButtonText: 'Select PDF File',
              placeholderText: 'Output images settings.',
              processButtonText: 'Convert PDF to Images',
              processIcon: Icons.picture_as_pdf_outlined,
              additionalOptions: [
                Text('Image Options:', style: placeholderStyle),
                const SizedBox(height: 8),
                Text('Format: JPG', style: placeholderStyle),
                Text('Resolution: 150 DPI', style: placeholderStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color pageBackgroundColor = isDarkMode ? const Color(0xFF3D3D1B) : const Color(0xFFF5F5DC);

    return Scaffold(
      backgroundColor: pageBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Old-School PDF Tools',
          style: TextStyle(
            fontFamily: 'serif',
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[300],
        iconTheme: IconThemeData(color: isDarkMode ? Colors.white : Colors.black),
      ),
      drawer: const AppDrawer(), // Add the AppDrawer here
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: <Widget>[
          _buildMergePdfUI(context, isDarkMode),
          _buildSplitPdfUI(context, isDarkMode),
          _buildCompressPdfUI(context, isDarkMode),
          _buildPdfToOfficeUI(context, isDarkMode),
          _buildOrganizePdfUI(context, isDarkMode),
          _buildEditPdfContentUI(context, isDarkMode),
          _buildImagePdfConversionUI(context, isDarkMode),
          Padding(
            padding: const EdgeInsets.all(24.0), // Increased padding for more space
            child: Text(
              'More tools coming soon...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontFamily: 'serif', // Keep it thematic
                color: isDarkMode ? Colors.white54 : Colors.black54,
              ),
            ),
          )
        ],
      ),
    );
  }
}
