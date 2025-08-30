import 'package:flutter/material.dart';
import 'package:BharatPDF/app_drawer.dart'; // Import AppDrawer

class NewSchoolToolsPage extends StatelessWidget {
  const NewSchoolToolsPage({super.key});

  // Helper for Card Styling
  Widget _buildToolCard(BuildContext context, {required String title, required IconData icon, required List<Widget> children}) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)), // M3 rounded corners
      color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              leading: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
              title: Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const Divider(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  // --- Existing Tool UIs ---
  // UI for PDF Editor
  Widget _buildPdfEditorUI(BuildContext context) {
    return _buildToolCard(
      context,
      title: 'Edit PDF Content',
      icon: Icons.edit_document_outlined,
      children: [
        Text('Modify text, images, and objects within your PDF documents.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            OutlinedButton.icon(icon: const Icon(Icons.text_fields), label: const Text('Text'), onPressed: () {}),
            OutlinedButton.icon(icon: const Icon(Icons.image_outlined), label: const Text('Images'), onPressed: () {}),
            OutlinedButton.icon(icon: const Icon(Icons.add_box_outlined), label: const Text('Objects'), onPressed: () {}),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Icon(Icons.picture_as_pdf_outlined, size: 50, color: Theme.of(context).colorScheme.secondary),
        ),
        const SizedBox(height: 8),
        Center(child: Text('Document Preview Area', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7)))),
      ],
    );
  }

  // UI for Annotate PDFs
  Widget _buildAnnotatePdfsUI(BuildContext context) {
    return _buildToolCard(
      context,
      title: 'Annotate & Markup',
      icon: Icons.draw_outlined,
      children: [
        Text('Add comments, highlights, and drawings to your PDFs.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          alignment: WrapAlignment.center,
          children: [
            FilterChip(label: const Text('Highlight'), selected: false, onSelected: (s) {}, avatar: const Icon(Icons.highlight_alt)),
            FilterChip(label: const Text('Underline'), selected: false, onSelected: (s) {}, avatar: const Icon(Icons.format_underline)),
            FilterChip(label: const Text('Comment'), selected: false, onSelected: (s) {}, avatar: const Icon(Icons.add_comment_outlined)),
            FilterChip(label: const Text('Freehand'), selected: false, onSelected: (s) {}, avatar: const Icon(Icons.gesture)),
          ],
        ),
        const SizedBox(height: 16),
         Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Icon(Icons.edit_note_outlined, size: 50, color: Theme.of(context).colorScheme.secondary),
        ),
        const SizedBox(height: 8),
        Center(child: Text('Interactive Document Area', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7)))),
      ],
    );
  }

  // UI for AI PDF Summarization
  Widget _buildAiSummaryUI(BuildContext context) {
    Set<String> summaryLengthSelection = {'medium'};

    return _buildToolCard(
      context,
      title: 'AI-Powered Summary',
      icon: Icons.auto_awesome_outlined,
      children: [
        Text('Generate concise summaries of your PDF documents using AI.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.file_upload_outlined),
          label: const Text('Select PDF for Summary'),
          onPressed: () { /* Placeholder */ },
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
        const SizedBox(height: 16),
        Text('Summary Length:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(value: 'short', label: Text('Short'), icon: Icon(Icons.notes_outlined)),
            ButtonSegment<String>(value: 'medium', label: Text('Medium'), icon: Icon(Icons.summarize_outlined)),
            ButtonSegment<String>(value: 'long', label: Text('Detailed'), icon: Icon(Icons.article_outlined)),
          ],
          selected: summaryLengthSelection,
          onSelectionChanged: (Set<String> newSelection) {
            // summaryLengthSelection = newSelection; // State change in StatefulWidget
          },
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.settings_suggest_outlined),
          label: const Text('Generate Summary'),
          onPressed: () { /* Placeholder */ },
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.tertiary,
            foregroundColor: Theme.of(context).colorScheme.onTertiary,
            padding: const EdgeInsets.symmetric(vertical: 12)
          ),
        ),
      ],
    );
  }

  // --- New Detailed Tool UIs ---

  // UI for Sign PDFs Digitally
  Widget _buildSignPdfsUI(BuildContext context) {
    String? _signatureType = 'draw'; // Example state for ChoiceChips

    return _buildToolCard(
      context,
      title: 'Sign PDFs Digitally',
      icon: Icons.fingerprint_outlined,
      children: [
        Text('Add your digital signature to PDF documents securely.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          icon: const Icon(Icons.file_present_outlined),
          label: const Text('Select PDF to Sign'),
          onPressed: () { /* Placeholder */ },
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
        const SizedBox(height: 16),
        Text('Signature Method:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          alignment: WrapAlignment.center,
          children: [
            ChoiceChip(
              label: const Text('Draw'),
              selected: _signatureType == 'draw',
              onSelected: (bool selected) { /* setState(() => _signatureType = 'draw'); */ },
              avatar: const Icon(Icons.draw_outlined),
            ),
            ChoiceChip(
              label: const Text('Type'),
              selected: _signatureType == 'type',
              onSelected: (bool selected) { /* setState(() => _signatureType = 'type'); */ },
              avatar: const Icon(Icons.text_fields_outlined),
            ),
            ChoiceChip(
              label: const Text('Upload'),
              selected: _signatureType == 'upload',
              onSelected: (bool selected) { /* setState(() => _signatureType = 'upload'); */ },
              avatar: const Icon(Icons.image_outlined),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.edit_attributes_outlined, size: 40, color: Theme.of(context).colorScheme.secondary),
              const SizedBox(height: 8),
              Text('Signature Pad / Preview Area', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7))),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.check_circle_outline),
          label: const Text('Apply Signature'),
          onPressed: () { /* Placeholder */ },
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ],
    );
  }

  // UI for OCR (Optical Character Recognition)
  Widget _buildOcrUI(BuildContext context) {
    String? _outputFormat = 'pdf'; // Example state

    return _buildToolCard(
      context,
      title: 'Recognize Text (OCR)',
      icon: Icons.document_scanner_outlined,
      children: [
        Text('Extract text from scanned PDFs or images, making it editable.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          icon: const Icon(Icons.image_search_outlined),
          label: const Text('Select Scanned PDF or Image'),
          onPressed: () { /* Placeholder */ },
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
        const SizedBox(height: 16),
        // Placeholder for language selection - a real DropdownButton would be used in a StatefulWidget
        ListTile(
          leading: Icon(Icons.language_outlined, color: Theme.of(context).colorScheme.onSurfaceVariant),
          title: Text('Language: English (US)', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          trailing: const Icon(Icons.arrow_drop_down),
          onTap: () { /* Show language picker */ },
          dense: true,
          contentPadding: EdgeInsets.zero,
        ),
        const SizedBox(height: 16),
        Text('Output Format:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        Wrap(
          spacing: 8.0,
          alignment: WrapAlignment.center,
          children: [
            ChoiceChip(
              label: const Text('Editable PDF'),
              selected: _outputFormat == 'pdf',
              onSelected: (bool selected) { /* setState(() => _outputFormat = 'pdf'); */ },
              avatar: const Icon(Icons.picture_as_pdf_outlined),
            ),
            ChoiceChip(
              label: const Text('Text File (.txt)'),
              selected: _outputFormat == 'txt',
              onSelected: (bool selected) { /* setState(() => _outputFormat = 'txt'); */ },
              avatar: const Icon(Icons.article_outlined),
            ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.settings_backup_restore_outlined),
          label: const Text('Start OCR Process'),
          onPressed: () { /* Placeholder */ },
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ],
    );
  }

  // UI for Cloud Sync & Collaboration
  Widget _buildCloudSyncUI(BuildContext context) {
    return _buildToolCard(
      context,
      title: 'Cloud Sync & Collaborate',
      icon: Icons.cloud_sync_outlined,
      children: [
        Center(child: Text('Status: Not Logged In', style: TextStyle(fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.8)))),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            OutlinedButton.icon(icon: const Icon(Icons.cloud_upload_outlined /* Replace with Google Drive icon */), label: const Text('Google Drive'), onPressed: (){}),
            OutlinedButton.icon(icon: const Icon(Icons.cloud_upload_outlined /* Replace with Dropbox icon */), label: const Text('Dropbox'), onPressed: (){}),
          ],
        ),
        const SizedBox(height: 16),
        Text('Shared Files:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 16)),
        Container(
          height: 100,
          margin: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Text('No files shared yet.\nLink a cloud service to see your shared documents.', textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7))),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.share_outlined),
          label: const Text('Share Current PDF'),
          onPressed: () { /* Placeholder - enabled if a PDF is active */ },
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ],
    );
  }

  // UI for Convert & Export Features
  Widget _buildConvertExportUI(BuildContext context) {
    bool _exportReadOnly = false; // Example state
    bool _compressExport = true;  // Example state

    return _buildToolCard(
      context,
      title: 'Convert & Export PDF',
      icon: Icons.swap_horiz_outlined,
      children: [
        Text('Convert your PDFs to various formats or export with specific options.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          icon: const Icon(Icons.file_open_outlined),
          label: const Text('Select PDF to Convert/Export'),
          onPressed: () { /* Placeholder */ },
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
        const SizedBox(height: 16),
        Text('Convert to:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          alignment: WrapAlignment.center,
          children: [
            ActionChip(label: const Text('Word'), avatar: const Icon(Icons.description_outlined), onPressed: (){}),
            ActionChip(label: const Text('Excel'), avatar: const Icon(Icons.table_chart_outlined), onPressed: (){}),
            ActionChip(label: const Text('PowerPoint'), avatar: const Icon(Icons.slideshow_outlined), onPressed: (){}),
            ActionChip(label: const Text('Image (JPG/PNG)'), avatar: const Icon(Icons.image_outlined), onPressed: (){}),
          ],
        ),
        const SizedBox(height: 16),
        Text('Export Options:', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        SwitchListTile(
          title: Text('Export as Read-Only', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          value: _exportReadOnly,
          onChanged: (bool value) { /* setState(() => _exportReadOnly = value); */ },
          dense: true,
          contentPadding: EdgeInsets.zero,
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        SwitchListTile(
          title: Text('Compress before Exporting', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          value: _compressExport,
          onChanged: (bool value) { /* setState(() => _compressExport = value); */ },
          dense: true,
          contentPadding: EdgeInsets.zero,
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Container(
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Text('Live Preview Area (Placeholder)', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.7))),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          icon: const Icon(Icons.download_done_outlined),
          label: const Text('Process & Export'),
          onPressed: () { /* Placeholder */ },
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ],
    );
  }


  // Placeholder for any remaining "Coming Soon" tools (if any)
  Widget _buildComingSoonTool(BuildContext context, String toolName, IconData icon) {
    return Card(
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      color: Theme.of(context).colorScheme.secondaryContainer.withOpacity(0.3),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.onSecondaryContainer),
        title: Text(toolName, style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.onSecondaryContainer)),
        subtitle: Text('Coming Soon!', style: TextStyle(fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.onSecondaryContainer.withOpacity(0.7))),
        trailing: const Icon(Icons.hourglass_empty),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New-School PDF Suite'),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend,
        elevation: 0,
      ),
      drawer: const AppDrawer(), // Add the AppDrawer here
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceDim,
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(8.0),
          children: <Widget>[
            _buildPdfEditorUI(context),
            _buildAnnotatePdfsUI(context),
            _buildAiSummaryUI(context),
            _buildSignPdfsUI(context),       // New
            _buildOcrUI(context),            // New
            _buildCloudSyncUI(context),      // New
            _buildConvertExportUI(context),  // New

            // Add any other "Coming Soon" tools here if necessary
            // For example, if there were more than the 4 specified.
            // _buildComingSoonTool(context, "Advanced Search", Icons.search_sharp),
          ],
        ),
      ),
    );
  }
}

// Extension for a slightly blended AppBar color (Material 3 style)
extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
