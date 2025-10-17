import 'package:api_test/logic/similarity.dart';
import 'package:api_test/main.dart';
import 'package:api_test/model/translated_words.dart';
import 'package:api_test/screens/translated_screen.dart';
import 'package:api_test/service/notifier.dart';
import 'package:api_test/widgets/custom_text_field.dart';
import 'package:api_test/widgets/cutom_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:api_test/service/translation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final textcontroller = TextEditingController();

  final langfrom = LanguageDropdownController();
  final langto = LanguageDropdownController();

  final service = TranslationService();

  @override
  void dispose() {
    textcontroller.dispose();
    langfrom.dispose();
    langto.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loading = false.obs;
    return Scaffold(
      appBar: AppBar(title: Text('Translator'), centerTitle: true),
      body: Obx(
        () =>
            loading.value
                ? Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    ModernTextField(
                      hintText: 'Enter text',
                      controller: textcontroller,
                    ),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        SizedBox(
                          width: 150,
                          child: LanguageDropdown(controller: langfrom),
                        ),

                        Spacer(),
                        IconButton(
                          onPressed: () {
                            var x = langfrom.selectedLanguage!;
                            langfrom.setLanguage(langto.selectedLanguage!);
                            langto.setLanguage(x);
                          },
                          icon: Icon(Icons.change_circle),
                        ),
                        Spacer(),
                        SizedBox(
                          width: 150,
                          child: LanguageDropdown(controller: langto),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          loading.value = true;
                          if (langfrom.selectedLanguage ==
                              langto.selectedLanguage) {
                            Get.snackbar(
                              'error',
                              'please make sure u selected diffrent languages to translate to',
                            );
                            loading.value = false;
                            return;
                          }
                          if (textcontroller.text
                              .trim()
                              .toLowerCase()
                              .isEmpty) {
                            Get.snackbar(
                              'error',
                              'please make sure you entered a word to translate',
                            );
                            loading.value = false;
                            return;
                          }
                          final values = wordBox.values.toList();
                          if (langfrom.selectedLanguage == 'Arabic') {
                            for (var val in values) {
                              if (val.ar ==
                                  textcontroller.text.trim().toLowerCase()) {
                                if (langto.selectedLanguage == 'English') {
                                  if (val.en != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                } else {
                                  if (val.it != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                }
                              }
                            }
                          } else if (langfrom.selectedLanguage == 'English') {
                            for (var val in values) {
                              if (val.en ==
                                  textcontroller.text.trim().toLowerCase()) {
                                if (langto.selectedLanguage == 'Arabic') {
                                  if (val.ar != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                } else {
                                  if (val.it != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                }
                              }
                            }
                          } else {
                            for (var val in values) {
                              if (val.it ==
                                  textcontroller.text.trim().toLowerCase()) {
                                if (langto.selectedLanguage == 'English') {
                                  if (val.en != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                } else {
                                  if (val.ar != null) {
                                    Get.to(
                                      TranslatedScreen(
                                        word: val.en!,
                                        from: langfrom.selectedLanguage!,
                                        to: langto.selectedLanguage!,
                                      ),
                                    );
                                    loading.value = false;
                                    return;
                                  } else {
                                    break;
                                  }
                                }
                              }
                            }
                          }
                          final translated = await service.translateText(
                            text: textcontroller.text.trim().toLowerCase(),
                            fromLang: langfrom.selectedLanguage!,
                            toLang: langto.selectedLanguage!,
                          );
                          String? engWord;
                          await Future.delayed(Duration(seconds: 5));
                          try {
                            if (langfrom.selectedLanguage == 'English' ||
                                langto.selectedLanguage == 'English') {
                              if (langfrom.selectedLanguage == 'English') {
                                engWord =
                                    textcontroller.text.trim().toLowerCase();
                              } else {
                                engWord = translated!;
                              }
                              wordBox.put(
                                langfrom.selectedLanguage == 'English'
                                    ? textcontroller.text.trim().toLowerCase()
                                    : translated!,
                                TranslatedWords.fromMap({
                                  langfrom.selectedLanguage!:
                                      textcontroller.text.trim().toLowerCase(),
                                  langto.selectedLanguage!: translated!,
                                }),
                              );
                            } else {
                              engWord = await service.translateText(
                                text: textcontroller.text,
                                fromLang: langfrom.selectedLanguage!,
                                toLang: 'en',
                              );
                              wordBox.put(
                                engWord,
                                TranslatedWords.fromMap({
                                  'English': engWord!,
                                  langfrom.selectedLanguage!:
                                      textcontroller.text.trim().toLowerCase(),
                                  langto.selectedLanguage!: translated!,
                                }),
                              );
                            }
                          } catch (e) {
                            Get.snackbar(
                              'error',
                              'there has been an error getting the translated text please try again',
                            );
                            loading.value = false;
                            return;
                          }

                          Get.to(
                            TranslatedScreen(
                              word: engWord,
                              from: langfrom.selectedLanguage!,
                              to: langto.selectedLanguage!,
                            ),
                          );
                          loading.value = false;
                        },
                        child: Text(
                          'Translate',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                            height: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}
