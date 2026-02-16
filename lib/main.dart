import 'package:flutter/material.dart';

void main() {
  runApp(const CounterImageToggleApp());
}

class CounterImageToggleApp extends StatelessWidget {
  const CounterImageToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CW1 Counter & Toggle',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  bool _isDark = false;
  bool _isFirstImage = true;

  int _step = 1;
  final List<int> _steps = const [1, 5, 10];
  final int _goal = 100;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  void _setStep(int value) {
    setState(() => _step = value);
  }

  void _increment() {
    setState(() {
      _counter += _step;
      if (_counter > _goal) _counter = _goal;
    });
  }

  void _decrement() {
    if (_counter == 0) return;
    setState(() {
      _counter -= _step;
      if (_counter < 0) _counter = 0;
    });
  }

  void _reset() {
    if (_counter == 0) return;
    setState(() => _counter = 0);
  }

  void _toggleImage() {
    setState(() => _isFirstImage = !_isFirstImage);
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (_counter / _goal).clamp(0.0, 1.0);
    final bool goalReached = _counter >= _goal;

    final ThemeData theme = _isDark
        ? ThemeData.dark(useMaterial3: true).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.dark,
            ),
            cardTheme: CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          )
        : ThemeData.light(useMaterial3: true).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
            cardTheme: CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          );

    return MaterialApp(
      theme: theme,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CW1 Counter & Toggle'),
          centerTitle: true,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                onPressed: _toggleTheme,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return RotationTransition(
                      turns: animation,
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                  child: Icon(
                    _isDark ? Icons.light_mode : Icons.dark_mode,
                    key: ValueKey<bool>(_isDark),
                  ),
                ),
                tooltip: _isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
              ),
            ),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final bool needsScroll = constraints.maxHeight < 600;
            
            final Widget content = Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: needsScroll ? MainAxisSize.min : MainAxisSize.max,
                mainAxisAlignment: needsScroll ? MainAxisAlignment.start : MainAxisAlignment.center,
                children: [
                  // Counter Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.numbers,
                                color: theme.colorScheme.primary,
                                size: 28,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Counter',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          
                          // Counter Display
                          TweenAnimationBuilder<int>(
                            tween: IntTween(begin: _counter, end: _counter),
                            duration: const Duration(milliseconds: 300),
                            builder: (context, value, child) {
                              return Text(
                                '$value',
                                style: theme.textTheme.displayLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                ),
                              );
                            },
                          ),
                          
                          const SizedBox(height: 20),

                          // Step Selector
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Step:',
                                  style: theme.textTheme.bodyLarge,
                                ),
                                const SizedBox(width: 12),
                                DropdownButton<int>(
                                  value: _step,
                                  underline: const SizedBox(),
                                  borderRadius: BorderRadius.circular(8),
                                  items: _steps
                                      .map((s) => DropdownMenuItem<int>(
                                            value: s,
                                            child: Text(
                                              '+$s',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: theme.colorScheme.primary,
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) _setStep(v);
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Action Buttons
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,
                            children: [
                              FilledButton.icon(
                                onPressed: _counter >= _goal ? null : _increment,
                                icon: const Icon(Icons.add),
                                label: Text('Add $_step'),
                              ),
                              FilledButton.tonalIcon(
                                onPressed: _counter == 0 ? null : _decrement,
                                icon: const Icon(Icons.remove),
                                label: Text('Remove $_step'),
                              ),
                              OutlinedButton.icon(
                                onPressed: _counter == 0 ? null : _reset,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          // Progress Section
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Goal Progress',
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '$_counter / $_goal',
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.0, end: progress),
                                    duration: const Duration(milliseconds: 500),
                                    curve: Curves.easeOutCubic,
                                    builder: (context, value, child) {
                                      return LinearProgressIndicator(
                                        value: value,
                                        minHeight: 12,
                                        backgroundColor: theme.colorScheme.surfaceVariant,
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          goalReached
                                              ? Colors.green
                                              : theme.colorScheme.primary,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${(progress * 100).round()}%',
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    if (goalReached)
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.check_circle,
                                            color: Colors.green,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Goal Reached!',
                                            style: theme.textTheme.bodyMedium?.copyWith(
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Image Toggle Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.image,
                                color: theme.colorScheme.primary,
                                size: 28,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Image Toggle',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Image Display
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: theme.colorScheme.outline.withOpacity(0.3),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                switchInCurve: Curves.easeInOut,
                                switchOutCurve: Curves.easeInOut,
                                transitionBuilder: (child, animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: Tween<double>(begin: 0.8, end: 1.0)
                                          .animate(animation),
                                      child: child,
                                    ),
                                  );
                                },
                                child: Image.asset(
                                  _isFirstImage
                                      ? 'assets/image1.png'
                                      : 'assets/image2.png',
                                  key: ValueKey<bool>(_isFirstImage),
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          FilledButton.icon(
                            onPressed: _toggleImage,
                            icon: const Icon(Icons.swap_horiz),
                            label: const Text('Toggle Image'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );

            if (needsScroll) {
              return SingleChildScrollView(
                child: content,
              );
            } else {
              return Center(child: content);
            }
          },
        ),
      ),
    );
  }
}