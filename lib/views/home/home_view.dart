import 'package:flutter/material.dart';
import 'package:basic_canvas_app/views/home/widgets/index.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isTablet = constraints.maxWidth >= 768;
            final bool isLandscape = constraints.maxWidth > constraints.maxHeight;
            final bool useTabletLayout = isTablet || (isLandscape && constraints.maxWidth >= 600);

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 8,
                children: [
                  if (useTabletLayout) ...{
                    // Tablet Layout
                    const Expanded(
                      child: Row(
                        spacing: 16,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Canvas
                          Expanded(
                            flex: 3,
                            child: AppCanvas(),
                          ),
                          // Controls
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                spacing: 16,
                                children: [
                                  // BrushPreview
                                  BrushPreview(isTabletLayout: true),
                                  // DrawingToolbar
                                  DrawingToolbar(isTabletLayout: true),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  } else ...{
                    // Phone Layout
                    const Expanded(
                      child: Column(
                        spacing: 8,
                        children: [
                          // BrushPreview
                          BrushPreview(),
                          // Canvas
                          Expanded(child: AppCanvas()),
                          // DrawingToolbar
                          DrawingToolbar(),
                        ],
                      ),
                    ),
                  },
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
