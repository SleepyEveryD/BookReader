import 'package:flutter/material.dart';
import '../services/wordreference_service.dart';

class TranslationPopup extends StatefulWidget {
  final String word;

  const TranslationPopup({
    super.key,
    required this.word,
  });

  @override
  State<TranslationPopup> createState() => _TranslationPopupState();
}

class _TranslationPopupState extends State<TranslationPopup> {

  Map<String, Map<String, List<String>>>? data;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {

    final cleanText = widget.word
        .trim()
        .replaceAll(RegExp(r'[^\p{L}]', unicode: true), '');

    print("Selected text: $cleanText");

    final result = await WordReferenceService.getConjugation(cleanText);

    print("Conjugation result: $result");

    setState(() {
      data = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      title: Text(widget.word),
      content: loading
          ? const SizedBox(
              height: 80,
              child: Center(child: CircularProgressIndicator()),
            )
          : data == null || data!.isEmpty
              ? const Text("No data found")
              : SizedBox(
                  width: 300,
                  child: ListView(
                    shrinkWrap: true,
                    children: data!.entries.map((mood) {

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            mood.key,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          ...mood.value.entries.map((tense) {

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  tense.key,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                ...tense.value.map((v) => Text(v)),

                                const SizedBox(height: 10),
                              ],
                            );

                          }),

                          const Divider()

                        ],
                      );

                    }).toList(),
                  ),
                ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Close"),
        )
      ],
    );
  }
}