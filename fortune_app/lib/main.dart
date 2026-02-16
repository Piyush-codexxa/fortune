import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const FortuneApp());
}

class FortuneApp extends StatelessWidget {
  const FortuneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fortune Cursor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6553FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F102B),
        useMaterial3: true,
      ),
      home: const FortuneHomePage(),
    );
  }
}

enum FortuneCategory {
  career,
  love,
  health,
  finance,
  personal,
}

extension FortuneCategoryUi on FortuneCategory {
  String get label {
    switch (this) {
      case FortuneCategory.career:
        return 'Career';
      case FortuneCategory.love:
        return 'Love';
      case FortuneCategory.health:
        return 'Health';
      case FortuneCategory.finance:
        return 'Finance';
      case FortuneCategory.personal:
        return 'Personal';
    }
  }

  IconData get icon {
    switch (this) {
      case FortuneCategory.career:
        return Icons.work_outline;
      case FortuneCategory.love:
        return Icons.favorite_border;
      case FortuneCategory.health:
        return Icons.health_and_safety_outlined;
      case FortuneCategory.finance:
        return Icons.account_balance_wallet_outlined;
      case FortuneCategory.personal:
        return Icons.self_improvement_outlined;
    }
  }

  Color get accent {
    switch (this) {
      case FortuneCategory.career:
        return const Color(0xFF6553FF);
      case FortuneCategory.love:
        return const Color(0xFFFF5A8A);
      case FortuneCategory.health:
        return const Color(0xFF3BB8A5);
      case FortuneCategory.finance:
        return const Color(0xFFE4A23A);
      case FortuneCategory.personal:
        return const Color(0xFF48A6FF);
    }
  }
}

class FortuneHomePage extends StatefulWidget {
  const FortuneHomePage({super.key});

  @override
  State<FortuneHomePage> createState() => _FortuneHomePageState();
}

class _FortuneHomePageState extends State<FortuneHomePage> {
  final Random _random = Random();

  final Map<FortuneCategory, List<String>> _fortunes =
      const <FortuneCategory, List<String>>{
        FortuneCategory.career: <String>[
          'A meaningful opportunity is closer than you think.',
          'A small action today can unlock steady progress this week.',
          'Someone will notice your consistency before the day ends.',
          'Say yes to focused work and no to distractions.',
        ],
        FortuneCategory.love: <String>[
          'Honest words will deepen a connection right now.',
          'Lead with patience and your message will land softly.',
          'A thoughtful gesture can open a new conversation.',
          'Listen first, then share what matters most to you.',
        ],
        FortuneCategory.health: <String>[
          'Give your body short breaks and your mind will clear.',
          'Simple routines today will feel rewarding tomorrow.',
          'A calm evening sets up a stronger morning.',
          'Consistency beats intensity for your next step.',
        ],
        FortuneCategory.finance: <String>[
          'Review one recurring expense and reclaim room in your budget.',
          'A practical choice now can pay off over the month.',
          'Delay an impulse purchase and trust your long-term plan.',
          'A clear spending limit creates confidence.',
        ],
        FortuneCategory.personal: <String>[
          'Your next chapter starts with one brave decision.',
          'Focus on one priority and let momentum build.',
          'The right pace is the one you can maintain.',
          'You are ready to outgrow an old assumption.',
        ],
      };

  late FortuneCategory _selectedCategory;
  String _currentFortune = 'Tap "Reveal Fortune" to get your first insight.';

  @override
  void initState() {
    super.initState();
    _selectedCategory = FortuneCategory.career;
  }

  void _revealFortune() {
    final List<String> categoryFortunes = _fortunes[_selectedCategory]!;
    setState(() {
      _currentFortune = categoryFortunes[_random.nextInt(categoryFortunes.length)];
    });
  }

  Future<void> _copyFortune() async {
    await Clipboard.setData(ClipboardData(text: _currentFortune));
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(
          content: Text('Fortune copied to clipboard'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          const Positioned(
            top: -80,
            left: -80,
            child: _GlowOrb(
              size: 230,
              color: Color(0xFF6553FF),
            ),
          ),
          const Positioned(
            bottom: -120,
            right: -90,
            child: _GlowOrb(
              size: 280,
              color: Color(0xFF2D8CFF),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Fortune Cursor',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select a category and reveal your guidance.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: FortuneCategory.values.map((FortuneCategory category) {
                      final bool selected = category == _selectedCategory;
                      return ChoiceChip(
                        selected: selected,
                        onSelected: (_) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        selectedColor: category.accent.withOpacity(0.35),
                        side: BorderSide(
                          color: selected ? category.accent : Colors.white24,
                        ),
                        avatar: Icon(
                          category.icon,
                          size: 18,
                          color: selected ? Colors.white : category.accent,
                        ),
                        label: Text(category.label),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        color: Colors.white.withOpacity(0.08),
                        border: Border.all(color: Colors.white24),
                        boxShadow: const <BoxShadow>[
                          BoxShadow(
                            color: Colors.black38,
                            blurRadius: 22,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Icon(
                            _selectedCategory.icon,
                            size: 42,
                            color: _selectedCategory.accent,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Category: ${_selectedCategory.label}',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _currentFortune,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Reveal again anytime for a new message.',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFF6553FF),
                      ),
                      onPressed: _revealFortune,
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text('Reveal Fortune'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Colors.white30),
                      ),
                      onPressed: _copyFortune,
                      icon: const Icon(Icons.copy_all_outlined),
                      label: const Text('Copy Fortune'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: <Color>[
              color.withOpacity(0.45),
              color.withOpacity(0.12),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}
