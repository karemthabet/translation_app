import 'package:hive/hive.dart';

part 'translated_words.g.dart';

@HiveType(typeId: 1)
class TranslatedWords {
  @HiveField(0)
  String? en;
  @HiveField(1)
  String? ar;
  @HiveField(2)
  String? it;

  TranslatedWords({this.en, this.ar, this.it});

  TranslatedWords.fromMap(Map<String, String> s) {
    for (var i in s.entries) {
      if (i.key == 'Arabic') {
        ar = i.value;
      }
      if (i.key == 'English') {
        en = i.value;
      }
      if (i.key == 'Italian') {
        it = i.value;
      }
    }
  }
}
