import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MermaidWidget extends StatefulWidget {
  final String chartId;
  final String definition;

  const MermaidWidget({
    super.key,
    required this.chartId,
    required this.definition,
  });

  @override
  State<MermaidWidget> createState() => _MermaidWidgetState();
}

class _MermaidWidgetState extends State<MermaidWidget> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0D0D0D))
      ..addJavaScriptChannel('Flutter', onMessageReceived: (message) {
        if (message.message == 'loaded') {
          setState(() => _isLoading = false);
        }
      })
      ..loadHtmlString(_buildHtml());
  }

  String _buildHtml() {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    body {
      margin: 0;
      padding: 16px;
      background: #0D0D0D;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 200px;
    }
    .mermaid {
      background: #0D0D0D;
    }
  </style>
</head>
<body>
  <div class="mermaid">
${widget.definition}
  </div>
  <script type="module">
    import mermaid from 'https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.esm.min.mjs';
    mermaid.initialize({ startOnLoad: true, theme: 'dark' });
    mermaid.run().then(() => {
      Flutter.postMessage('loaded');
    });
  </script>
</body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF252525)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF252525), width: 1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.account_tree_outlined,
                        size: 16, color: Color(0xFFE8754A)),
                    const SizedBox(width: 8),
                    Text(
                      'Diagram',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[400],
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.zoom_in, size: 18, color: Color(0xFF9E9E9E)),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      icon: const Icon(Icons.zoom_out, size: 18, color: Color(0xFF9E9E9E)),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // WebView
          SizedBox(
            height: 250,
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A)))
                : WebViewWidget(controller: _controller),
          ),
        ],
      ),
    );
  }
}
