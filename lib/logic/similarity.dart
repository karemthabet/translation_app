import 'package:api_test/main.dart';
import 'package:string_similarity/string_similarity.dart';

List<String> somthing(String target) {
  final wordss = wordBox.values.toList();
  final words = <String>[];
  for (var s in wordss) {
    try {
      words.add(s.en!);
    } catch (e) {
      //hey
    }
  }

  Map<String, double> scores = {};
  for (var word in words) {
    scores.addAll({word: target.similarityTo(word)});
  }

  var entries = scores.entries.toList();

  entries.sort((a, b) => b.value.compareTo(a.value));
  var sortedMap = Map.fromEntries(entries.where((e) => e.value >= 0.6));

  return sortedMap.keys.toList();
}
