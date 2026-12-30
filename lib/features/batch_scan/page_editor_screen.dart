// Full-screen editor for one page: big preview, filter strip, rotate.
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/tips/first_use_tip.dart';
import '../enhance/filter_strip.dart';
import '../enhance/image_filters.dart';

class PageEditResult {
  const PageEditResult(this.path, this.filter, this.applyAll);
  final String path;
  final ImageFilter filter;
  final bool applyAll;
}

String _rotateFile(String path) {
  final src = img.decodeImage(File(path).readAsBytesSync());
  if (src == null) return path;
  final out = path.replaceFirst(RegExp(r'(_r\d+)?(\.\w+)$'),
      '_r${DateTime.now().microsecondsSinceEpoch}.jpg');
  File(out).writeAsBytesSync(
      img.encodeJpg(img.copyRotate(src, angle: 90), quality: 95));
  return out;
}

class PageEditorScreen extends StatefulWidget {
  const PageEditorScreen({super.key, required this.path, required this.filter});
  final String path;
  final ImageFilter filter;
  @override
  State<PageEditorScreen> createState() => _PageEditorScreenState();
}

class _PageEditorScreenState extends State<PageEditorScreen> {
  late String _path = widget.path;
  late ImageFilter _filter = widget.filter;
  bool _busy = false;
  Future<Uint8List>? _preview;

  @override
  void initState() {
    super.initState();
    _reload();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) showFirstUseTip(context, TipId.editor);
    });
  }

  void _reload() => _preview = ImageFilters.previewBytes(_path, _filter);

  void _select(ImageFilter f) => setState(() {
        _filter = f;
        _reload();
      });

  Future<void> _rotate() async {
    setState(() => _busy = true);
    final out = await compute(_rotateFile, _path);
    if (!mounted) return;
    setState(() {
      _path = out;
      _busy = false;
      _reload();
    });
  }

  void _close(bool all) =>
      Navigator.of(context).pop(PageEditResult(_path, _filter, all));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close(false);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: Text(l.editPage,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => _close(false)),
          actions: [
            IconButton(
                tooltip: l.rotateRight,
                icon: const Icon(Icons.rotate_right),
                onPressed: _busy ? null : _rotate),
          ],
        ),
        body: Column(children: [
          Expanded(
            child: FutureBuilder<Uint8List>(
              future: _preview,
              builder: (_, s) => Stack(alignment: Alignment.center, children: [
                if (s.hasData)
                  InteractiveViewer(
                      maxScale: 4,
                      child: Image.memory(s.data!, gaplessPlayback: true)),
                if (!s.hasData || _busy) const CircularProgressIndicator(),
              ]),
            ),
          ),
          FilterStrip(sourcePath: _path, selected: _filter, onSelect: _select),
          Padding(
            padding: EdgeInsets.fromLTRB(
                16, 4, 16, MediaQuery.of(context).padding.bottom + 12),
            child: Row(children: [
              Expanded(
                child: OutlinedButton(
                    onPressed: () => _close(true),
                    child: Text(l.applyFilterToAll)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary),
                    onPressed: () => _close(false),
                    child: Text(l.done)),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
