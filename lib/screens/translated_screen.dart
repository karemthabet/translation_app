import 'package:api_test/logic/similarity.dart';
import 'package:api_test/main.dart';
import 'package:api_test/model/translated_words.dart';
import 'package:flutter/material.dart';

class TranslatedScreen extends StatelessWidget {
  const TranslatedScreen({
    super.key,
    required this.word,
    required this.from,
    required this.to,
  });
  final String word;
  final String from;
  final String to;

  List<String> getData(String word) {
    return somthing(word);
  }

  List<TranslatedWords> getWords(List<String> words) {
    final x = <TranslatedWords>[];
    for (int i = 0; i < words.length; i++) {
      x.add(wordBox.values.firstWhere((x) => x.en == words[i]));
    }
    return x;
  }

  @override
  Widget build(BuildContext context) {
    final x = getData(word);
    final words = getWords(x);
    return Scaffold(
      appBar: AppBar(title: Text('translated')),
      body: ListView.builder(
        itemCount: words.length,
        itemBuilder:
            (context, index) => Column(
              children: [
                Text(
                  (from == 'Arabic')
                      ? words[index].ar ?? 'null'
                      : (from == 'English')
                      ? words[index].en ?? 'null'
                      : (from == 'Italian')
                      ? words[index].it ?? 'null'
                      : 'error',
                ),
                Divider(),
                Text(
                  (to == 'Arabic')
                      ? words[index].ar ?? 'null'
                      : (to == 'English')
                      ? words[index].en ?? 'null'
                      : (to == 'Italian')
                      ? words[index].it ?? 'null'
                      : 'error',
                ),
                Divider(color: Colors.black, thickness: 25, height: 25),
              ],
            ),
      ),
    );
  }
}
