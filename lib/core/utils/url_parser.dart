List<int> extractIds(List<dynamic>? urls) {
  if (urls == null) return [];
  return urls
      .map((url) => int.tryParse(url.toString().split('/').last))
      .whereType<int>()
      .toList();
}