import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    ),
  );
}

/// The available color cards.
///
/// BONUS (extensible): the UI is built from the service's internal map, so if you
/// add a new enum value + add it to the service maps, the views adapt without
/// code changes.
enum ColorType { red, green, yellow, blue }

/// Global state (Observer pattern).
final ColorService colorService = ColorService();

class ColorService extends ChangeNotifier {
  /// BONUS: Keep stats in a single map<ColorType, int>.
  final Map<ColorType, int> _tapCounts = {
    for (final type in ColorType.values) type: 0,
  };

  /// You can extend this map when introducing new colors.
  final Map<ColorType, Color> _colors = {
    ColorType.red: Colors.red,
    ColorType.green: Colors.green,
    ColorType.yellow: Colors.yellow,
    ColorType.blue: Colors.blue,
  };

  Map<ColorType, int> get tapCounts => Map.unmodifiable(_tapCounts);

  int tapsOf(ColorType type) => _tapCounts[type] ?? 0;

  Color colorOf(ColorType type) => _colors[type] ?? Colors.grey;

  void increment(ColorType type) {
    _tapCounts[type] = tapsOf(type) + 1;
    notifyListeners();
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0 ? const ColorTapsScreen() : const StatisticsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.tap_and_play), label: 'Taps'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Statistics'),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Taps')),
      body: ListenableBuilder(
        listenable: colorService,
        builder: (context, _) {
          // No state drilling: build the UI directly from the service map.
          final types = colorService.tapCounts.keys.toList();

          return ListView(
            padding: const EdgeInsets.all(10),
            children: types.map((t) => ColorTap(type: t)).toList(),
          );
        },
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  const ColorTap({super.key, required this.type});

  final ColorType type;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: colorService,
      builder: (context, _) {
        final backgroundColor = colorService.colorOf(type);
        final tapCount = colorService.tapsOf(type);

        return GestureDetector(
          onTap: () => colorService.increment(type),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            width: double.infinity,
            height: 100,
            child: Center(
              child: Text(
                'Taps: $tapCount',
                style: const TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        );
      },
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: Center(
        child: ListenableBuilder(
          listenable: colorService,
          builder: (context, _) {
            final entries = colorService.tapCounts.entries.toList();

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: entries
                  .map(
                    (e) => Text(
                      '${e.key.name} taps: ${e.value}',
                      style: const TextStyle(fontSize: 24),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
    );
  }
}
