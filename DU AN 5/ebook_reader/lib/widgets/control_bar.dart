import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reader_provider.dart';

class ControlBar extends StatelessWidget {
  final PageController pageController;

  const ControlBar({super.key, required this.pageController});

  @override
  Widget build(BuildContext context) {
    final rp = Provider.of<ReaderProvider>(context);

    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            if (rp.currentPage > 0) {
              pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          },
        ),
        Expanded(
          child: Slider(
            value: (rp.currentPage + 1).toDouble(),
            min: 1,
            max: rp.pages.length.toDouble(),
            onChanged: (v) =>
                pageController.jumpToPage(v.toInt() - 1),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            if (rp.currentPage < rp.pages.length - 1) {
              pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          },
        ),
      ],
    );
  }
}

