import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../api_service.dart';
import '../quote_model.dart';
import '../theme_provider.dart';
import '../skins/glassmorphic_skin.dart';
import '../skins/immersive_skin.dart';
import '../skins/typography_skin.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final ApiService _apiService = ApiService();
  Quote? _currentQuote;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchNewQuote();
  }

  Future<void> _fetchNewQuote() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final quote = await _apiService.fetchQuote();
      if (mounted) {
        setState(() {
          _currentQuote = quote;
        });
      }
    } catch (e) {
      if (mounted) {
        try {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error loading quote: \$e')));
        } catch (_) {
          // Ignore if scaffold messenger is not available (like in tests)
        }
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showThemePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose a Theme',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ThemePreviewCard(
                    themeType: ThemeType.glass,
                    title: 'Glass',
                    color: Colors.blue.withOpacity(0.5),
                  ),
                  _ThemePreviewCard(
                    themeType: ThemeType.typography,
                    title: 'Poster',
                    color: Colors.yellow,
                  ),
                  _ThemePreviewCard(
                    themeType: ThemeType.immersive,
                    title: 'Story',
                    color: Colors.brown,
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        Widget activeSkin;

        switch (themeProvider.currentTheme) {
          case ThemeType.glass:
            activeSkin = GlassmorphicSkin(quote: _currentQuote);
            break;
          case ThemeType.typography:
            activeSkin = TypographySkin(quote: _currentQuote);
            break;
          case ThemeType.immersive:
            activeSkin = ImmersiveSkin(quote: _currentQuote);
            break;
        }

        return Scaffold(
          body: GestureDetector(
            onTap: _fetchNewQuote, // Tap anywhere to get a new quote
            child: Stack(
              children: [
                activeSkin,

                // Top controls
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (_isLoading)
                          const Padding(
                            padding: EdgeInsets.only(right: 16.0),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                          ),
                        IconButton(
                          icon: const Icon(
                            Icons.palette_outlined,
                            color: Colors.white,
                            size: 32,
                          ),
                          onPressed: () => _showThemePicker(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThemePreviewCard extends StatelessWidget {
  final ThemeType themeType;
  final String title;
  final Color color;

  const _ThemePreviewCard({
    required this.themeType,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isSelected = themeProvider.currentTheme == themeType;

    return GestureDetector(
      onTap: () {
        themeProvider.setTheme(themeType);
        Navigator.pop(context);
      },
      child: Column(
        children: [
          Container(
            width: 80,
            height: 120,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.deepPurple : Colors.transparent,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.deepPurple : Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }
}
