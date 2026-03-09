import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

class FaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const FaqItem({super.key, required this.question, required this.answer});

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: BoxBorder.fromLTRB(bottom: BorderSide(width: 1, color: Colors.grey.shade100))
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() => expanded = !expanded);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: TitleTextUtil(text: widget.question, size: TitleSize.large,fontWeight: FontWeight.w600,)),
                  Icon(
                    expanded
                        ? Icons.remove_circle_outline
                        : Icons.add_circle_outline_sharp,

                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: BodyTextUtil(text: widget.answer, size: BodySize.medium, textColor: Colors.grey.shade600,),
            ),
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
