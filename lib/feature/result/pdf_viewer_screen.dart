// pdf_viewer_screen.dart (fully improved)
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PdfViewerScreen extends StatefulWidget {
  final String fileUrl;
  final String localPath;
  final String fileName;

  const PdfViewerScreen({
    Key? key,
    required this.fileUrl,
    required this.localPath,
    required this.fileName,
  }) : super(key: key);

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  late PDFViewController pdfController;
  int pages = 0;
  int currentPage = 0;
  bool isReady = false;
  bool _downloading = false;

  Future<void> _downloadFile() async {
    if (_downloading) return;
    setState(() => _downloading = true);

    try {
      final src = File(widget.localPath);
      final docsDir = await getApplicationDocumentsDirectory();
      final fileName = widget.fileName;
      final targetPath = '${docsDir.path}/$fileName';
      final targetFile = File(targetPath);

      if (await targetFile.exists()) {
        await targetFile.delete();
      }

      await src.copy(targetPath);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved as: $fileName'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Download failed: $e')),
      );
    } finally {
      setState(() => _downloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.fileName,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: _downloading
                ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : Icon(Icons.download),
            onPressed: _downloading ? null : _downloadFile,
            tooltip: 'Download PDF',
          ),
        ],
      ),
      body: Stack(
        children: [
          PDFView(
            filePath: widget.localPath,
            enableSwipe: true,
            swipeHorizontal: false,
            autoSpacing: false,
            pageFling: true,
            pageSnap: true,
            fitPolicy: FitPolicy.BOTH,
            onRender: (pages) {
              setState(() {
                this.pages = pages!;
                isReady = true;
              });
            },
            onError: (error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error loading PDF: $error')),
              );
            },
            onPageError: (page, error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Page $page error: $error')),
              );
            },
            onViewCreated: (PDFViewController pdfViewController) {
              pdfController = pdfViewController;
            },
            onPageChanged: (int? page, int? total) {
              if (page != null) {
                setState(() {
                  currentPage = page;
                });
              }
            },
          ),
          if (!isReady)
            Center(child: CircularProgressIndicator()),
        ],
      ),
      bottomNavigationBar: pages > 0
          ? Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        color: Colors.black87,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Page ${currentPage + 1} of $pages',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      )
          : null,
    );
  }
}