import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/app_data.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() =>
      _DiaryScreenState();
}

class _DiaryScreenState
    extends State<DiaryScreen> {

late TextEditingController controller;

@override
void initState() {
super.initState();

controller = TextEditingController(
text: Provider.of<AppData>(
context,
listen: false,
).diary,
);
}

@override
void dispose() {
controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {

  final appData =
  Provider.of<AppData>(context);

  return Scaffold(

    appBar: AppBar(
      title: const Text(
        "Diary 📖",
      ),
    ),

    body: Padding(

      padding:
      const EdgeInsets.all(20),

      child: Column(

        children: [

          Expanded(

            child: TextField(

              controller: controller,

              expands: true,

              maxLines: null,

              textAlignVertical:
              TextAlignVertical.top,

              decoration:
              const InputDecoration(

                hintText:
                "How was your day?",

              ),

            ),

          ),

          const SizedBox(
            height: 20,
          ),

          SizedBox(

            width: double.infinity,

            child: FilledButton.icon(

              icon:
              const Icon(Icons.save),

              label:
              const Text(
                "Save",
              ),

              onPressed: () {

                appData.updateDiary(
                  controller.text,
                );

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(

                  const SnackBar(

                    content: Text(
                      "Diary saved 🌱",
                    ),

                  ),

                );

              },

            ),

          ),

        ],

      ),

    ),

  );

}

}