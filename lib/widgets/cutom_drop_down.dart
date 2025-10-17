import 'package:api_test/service/notifier.dart';
import 'package:flutter/material.dart';

class LanguageDropdown extends StatefulWidget {
  final List<String> languages ;
  final LanguageDropdownController controller;

  const LanguageDropdown({
    super.key,
    this.languages= const ['Arabic' , 'English' , 'Italian'],
    required this.controller,
  });

  @override
  State<LanguageDropdown> createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_update);
    widget.controller.setLanguage(widget.languages.first);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    super.dispose();
  }

  void _update() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final selectedLanguage =
        widget.controller.selectedLanguage ?? widget.languages.first;

    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(16),
      shadowColor: Colors.black26,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedLanguage,
            isExpanded: true,
            icon: const Icon(Icons.language, color: Colors.grey),
            style: const TextStyle(fontSize: 16, color: Colors.black),
            dropdownColor: Colors.white,
            items: widget.languages
                .map((lang) => DropdownMenuItem(
                      value: lang,
                      child: Text(lang),
                    ))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                widget.controller.setLanguage(value);
              }
            },
          ),
        ),
      ),
    );
  }
}
