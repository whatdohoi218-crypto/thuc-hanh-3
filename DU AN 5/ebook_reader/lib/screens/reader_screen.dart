import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reader_provider.dart';
import '../widgets/control_bar.dart';

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({super.key});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late PageController _pageController;
  Timer? _hideTimer;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    final rp = Provider.of<ReaderProvider>(context, listen: false);
    _pageController = PageController(initialPage: rp.currentPage);
    _startHideTimer();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 4), () {
      setState(() => _showControls = false);
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReaderProvider>(builder: (context, rp, _) {
      if (rp.loadingBook) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      return Scaffold(
        body: GestureDetector(
          onTap: () {
            setState(() => _showControls = !_showControls);
            if (_showControls) _startHideTimer();
          },
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: rp.pages.length,
                onPageChanged: (i) {
                  rp.goToPage(i);
                  _startHideTimer();
                },
                itemBuilder: (context, i) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      rp.pages[i],
                      style: TextStyle(
                        fontSize: rp.settings.fontSize,
                        height: 1.6,
                      ),
                    ),
                  );
                },
              ),

              // TOP BAR
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                top: _showControls ? 0 : -90,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  color: (Theme.of(context).appBarTheme.backgroundColor ??
                          Colors.black87)
                      .withOpacity(0.9),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(rp.book?.title ?? "",
                          style: const TextStyle(fontSize: 16)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.brightness_6),
                            onPressed: rp.toggleDarkMode,
                          ),
                          IconButton(
                            icon: const Icon(Icons.format_size),
                            onPressed: () =>
                                rp.setFontSize(rp.settings.fontSize + 2),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),

              // BOTTOM BAR
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                bottom: _showControls ? 0 : -80,
                left: 0,
                right: 0,
                child: Container(
                  height: 70,
                  color: Theme.of(context).colorScheme.surface.withOpacity(0.9),
                  child: ControlBar(pageController: _pageController),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
