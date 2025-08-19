# basic_canvas_app

A basic Flutter application that allows users to draw on a canvas with customisable brush settings and live preview functionality.

** FEATURES

1. Drawing Canvas
- Smooth drawing with touch or mouse input.
- Implemented with Flutter's CustomPainter for efficient rendering.
- Implements quadratic Bezier curves for natural-looking strokes.
- One-tap button to clear the canvas.
- Adapts to different screen sizes (tablet vs phone).

2. Brush Preview
- Real-time visualisation of brush size and colour. 
- Shows exactly how your brush will appear before drawing.

3. Drawing Toolbar
- Slider to adjust brush size from 1px to 50px with live feedback.
- Quick palette of common colours.
- Dialog with extended colour options.
- Selected colours are highlighted with white borders.

4. Responsive Layout
- Side-by-side canvas and controls on larger screens/landscape.
- Stacked vertical layout on smaller screens.
- Font sizes and spacing adjust based on screen size.

** STATE MANAGEMENT

- Uses the Provider package for reactive state management.
- All drawing state managed in DrawingProvider.
- Uses Provider's Selector widget to minimise unnecessary rebuilds.

** COMPONENTS

1. Models
- Stroke: Represents a single drawing stroke with points and paint properties.
- Normalised Coordinates: Strokes are stored in normalised coordinates (0.0 to 1.0) for adapting the canvas to different screen sizes.

2. Providers
- DrawingProvider: Manages brush settings, canvas state, and stroke collection.
- State Persistence: Maintains drawing state across widget rebuilds.

3. Views & Widgets
- HomeScreen: Main screen with responsive layout logic.
- AppCanvas: Interactive drawing surface with gesture detection.
- CanvasPainter: CustomPainter implementation for rendering strokes and drawing on the canvas.
- BrushPreview: Live preview of current brush settings.
- DrawingToolbar: Controls for brush size and colour selection.
- ColourPicker: Extended colour selection dialog for more colour selection.

** TECHNICAL IMPLEMENTATION

1. Drawing System
- GestureDetector captures pan gestures for drawing.
- Each stroke collects normalised coordinate points.
- Uses quadratic Bezier curves for smooth line rendering.
- Canvas repaints automatically as strokes are added.
- Changing the brush size or colour only affects new strokes; previously drawn strokes are not updated retroactively.

2. Coordinate System
- Normalisation: All points are normalised to 0.0-1.0 range for canvas-size independence.
- Denormalisation: Points are converted back to pixel coordinates during rendering.
- Responsive Canvas: Canvas adapts to available space while maintaining drawing accuracy.

3. Performance Optimisations
- Uses Selector widgets to rebuild only when specific state changes.
- Strokes are stored efficiently in normalised coordinates.

** HOW TO USE THE APP

- Tap and drag on the white canvas area to draw.
- Use the slider to change brush thickness (1-50px).
- Colours: 
   - Tap any colour in the basic palette for quick selection.
   - Use "More Colours" button for extended colour options.
- Preview Changes: Watch the brush preview update in real-time.
- Clear Canvas: Tap the clear button to clear the canvas and remove all drawings.

** ASSUMPTIONS MADE

Based on the project requirements, the following assumptions were made during development:
1. Drawing Canvas:
- Users will primarily draw continuous strokes rather than discrete shapes.
- A simple slider interface is sufficient for brush size control.
- Flutter's CustomPainter is the preferred approach for canvas rendering.

2. Brush Preview Requirements:
- The preview should update immediately when brush settings change.
- A simple circular preview accurately represents the brush appearance.
- Both brush size and colour need to be visible simultaneously.

3. UI Layout Requirements:
- Tablet Detection: Width >= 768px OR landscape with width >= 600px.
- Tablet Layout: Horizontal layout with 3:1 canvas-to-controls ratio. This means the canvas takes 75% of the screen width, while the toolbar takes 25% of the screen width.
- Phone Layout: Vertical stack (Preview -> Canvas -> Toolbar).
- Responsive Scaling: Components and fonts scale automatically based on device type.

4. State Management Requirements:
- Provider was chosen as the state management solution.
- UI components should automatically update when brush settings change.
- Strokes should remain on canvas during brush setting changes.

5. Technical Implementation Assumptions:
- Multi-touch gestures (zoom, pan) are not required for this basic drawing app.
- A combination of preset colours and extended picker provides adequate colour choice.
- A simple "clear all" function is sufficient (no undo/redo required for this basic app).
- Smooth drawing experience on modern mobile devices and tablet responsiveness are the priorities.


** GETTING STARTED

A. Prerequisites
- Flutter SDK
- Dart SDK
- IDE with Flutter support (VS Code, Android Studio, etc.)

B. Installation
1. Clone the repository
2. Run flutter pub get to install dependencies
3. Run flutter run to start the app

C. Dependencies
- flutter: Flutter SDK
- provider: ^6.1.5 (State management)
- cupertino_icons: ^1.0.8 (iOS-style icons)