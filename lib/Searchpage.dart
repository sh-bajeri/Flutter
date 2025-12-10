import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة العناصر
    List<String> items = [
      "الاسم ",
      "التخصص ",

      "المستوى ",
      "الكلية ",
    ];

    // نصوص خاصة لكل عنصر
    List<String> descriptions = [
      "شيماء باجري",
      "علوم حاسب",
      "الثالث",
      "كلية الحاسبات",

    ];

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.label),
          title: Text(items[index]),
          subtitle: Text(descriptions[index]),
        );
      },
    );
  }
}
