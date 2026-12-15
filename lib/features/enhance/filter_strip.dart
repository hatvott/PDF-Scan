// Horizontal strip of filter thumbnails, each rendered from the real page.
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import 'image_filters.dart';

String filterLabel(AppLocalizations l, ImageFilter f) => switch (f) {
      ImageFilter.original => l.filterOriginal,
      ImageFilter.clean => l.filterAuto,
      ImageFilter.magic => l.filterMagic,
      ImageFilter.bw => l.filterBw,
      ImageFilter.grayscale => l.filterGray,
      ImageFilter.sharp => l.filterSharp,
      ImageFilter.bright => l.filterBright,
    };

class FilterStrip extends StatefulWidget {
  const FilterStrip({
    super.key,
    required this.sourcePath,
    required this.selected,
    required this.onSelect,
  });
  final String sourcePath;
  final ImageFilter selected;
  final ValueChanged<ImageFilter> onSelect;

  @override
  State<FilterStrip> createState() => _FilterStripState();
}

class _FilterStripState extends State<FilterStrip> {
  final _thumbs = <ImageFilter, Future<Uint8List>>{};

  Future<Uint8List> _thumb(ImageFilter f) => _thumbs.putIfAbsent(
      f, () => ImageFilters.previewBytes(widget.sourcePath, f, maxDim: 220));

  @override
  void didUpdateWidget(FilterStrip old) {
    super.didUpdateWidget(old);
    if (old.sourcePath != widget.sourcePath) _thumbs.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SizedBox(
      height: 112,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          for (final f in ImageFilter.values)
            GestureDetector(
              onTap: () => widget.onSelect(f),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(children: [
                  Container(
                    width: 64,
                    height: 84,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: f == widget.selected
                              ? AppColors.primary
                              : AppColors.border,
                          width: f == widget.selected ? 3 : 1),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: FutureBuilder<Uint8List>(
                      future: _thumb(f),
                      builder: (_, s) => s.hasData
                          ? Image.memory(s.data!,
                              fit: BoxFit.cover, gaplessPlayback: true)
                          : const ColoredBox(color: AppColors.surface),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(filterLabel(l, f),
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: f == widget.selected
                              ? FontWeight.w700
                              : FontWeight.w500)),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}
