/// Splits [pages] into separate documents. A page index in [breaks] starts a
/// new document; index 0 and out-of-range values are ignored.
List<List<String>> splitPages(List<String> pages, Set<int> breaks) {
  final groups = <List<String>>[];
  for (var i = 0; i < pages.length; i++) {
    if (i == 0 || breaks.contains(i)) groups.add([]);
    groups.last.add(pages[i]);
  }
  return groups;
}

/// Break positions after the page at [removed] is deleted.
Set<int> breaksAfterDelete(Set<int> breaks, int removed, int newLength) => {
      for (final b in breaks)
        if ((b > removed ? b - 1 : b) case final i when i > 0 && i < newLength) i,
    };
