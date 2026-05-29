import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'history.dart';
import 'oil.dart';
import 'peanut.dart';
import 'settings.dart';
import 'shared.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  runApp(OilPnlApp(preferences: preferences));
}

class OilPnlApp extends StatefulWidget {
  const OilPnlApp({super.key, required this.preferences});

  final SharedPreferences preferences;

  @override
  State<OilPnlApp> createState() => _OilPnlAppState();
}

class _OilPnlAppState extends State<OilPnlApp> {
  late AppLanguage _language;
  late FormulaSettings _settings;
  FormulaSettings? _previousSettings;
  late List<HistoryEntry> _history;
  bool _settingsWereMigrated = false;
  bool _migrationNoticeShown = false;

  @override
  void initState() {
    super.initState();
    _language =
        AppLanguage.fromCode(widget.preferences.getString('language') ?? 'en');
    _settings = FormulaSettings.normalizeLoaded(
      FormulaSettings.fromJson(
        _readJsonMap(widget.preferences.getString('formula_settings')),
      ),
    );
    unawaited(_persistSettingsIfNeeded());
    _previousSettings = _readFormulaSettings('previous_formula_settings');
    _history =
        _readHistory(widget.preferences.getStringList('history_entries'));
  }

  Map<String, dynamic>? _readJsonMap(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  FormulaSettings? _readFormulaSettings(String key) {
    final json = _readJsonMap(widget.preferences.getString(key));
    if (json == null) {
      return null;
    }
    return FormulaSettings.fromJson(json);
  }

  List<HistoryEntry> _readHistory(List<String>? rawList) {
    if (rawList == null) {
      return [];
    }

    return rawList
        .map((item) =>
            HistoryEntry.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList()
        .reversed
        .toList();
  }

  Future<void> _updateLanguage(AppLanguage language) async {
    setState(() {
      _language = language;
    });
    await widget.preferences.setString('language', language.code);
  }

  Future<void> _persistSettingsIfNeeded() async {
    final raw = widget.preferences.getString('formula_settings');
    final normalized = jsonEncode(_settings.toJson());
    if (raw != normalized) {
      await widget.preferences.setString('formula_settings', normalized);
      if (mounted) {
        setState(() {
          _settingsWereMigrated = true;
        });
      }
    }
  }

  void _showMigrationNoticeIfNeeded(BuildContext context) {
    if (!_settingsWereMigrated || _migrationNoticeShown) {
      return;
    }
    _migrationNoticeShown = true;
    final text = AppText(_language);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(text.settingsFixedNotice)),
      );
    });
  }

  Future<void> _updateSettings(FormulaSettings settings) async {
    final previousSettings = _settings;
    setState(() {
      _previousSettings = previousSettings;
      _settings = settings;
    });
    await widget.preferences.setString(
      'previous_formula_settings',
      jsonEncode(previousSettings.toJson()),
    );
    await widget.preferences
        .setString('formula_settings', jsonEncode(settings.toJson()));
  }

  Future<void> _addHistory(HistoryEntry entry) async {
    final updated = [entry, ..._history];
    setState(() {
      _history = updated;
    });
    await widget.preferences.setStringList(
      'history_entries',
      updated.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }

  Future<void> _clearHistory() async {
    setState(() {
      _history = [];
    });
    await widget.preferences.remove('history_entries');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oil P&L Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAppGreen,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: kAppGreen,
        canvasColor: kAppGreen,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: kAppGreen,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: kAppNavBg,
          indicatorColor: kAppNavSelected,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return TextStyle(
              color: kAppTextDark,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w800
                  : FontWeight.w600,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            return IconThemeData(
              color: kAppTextDark,
              size: states.contains(WidgetState.selected) ? 30 : 28,
            );
          }),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: kAppCream,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: ThemeData.light().textTheme.headlineSmall?.copyWith(
                color: kAppTextDark,
                fontWeight: FontWeight.w800,
              ),
          contentTextStyle: ThemeData.light().textTheme.bodyLarge?.copyWith(
                color: kAppTextMuted,
                height: 1.45,
                fontWeight: FontWeight.w600,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        textTheme: ThemeData.light().textTheme.apply(
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
      ),
      home: Builder(
        builder: (context) {
          _showMigrationNoticeIfNeeded(context);
          return AppShell(
            language: _language,
            settings: _settings,
            previousSettings: _previousSettings,
            history: _history,
            onLanguageChanged: _updateLanguage,
            onSettingsChanged: _updateSettings,
            onHistoryAdd: _addHistory,
            onHistoryClear: _clearHistory,
          );
        },
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.language,
    required this.settings,
    required this.previousSettings,
    required this.history,
    required this.onLanguageChanged,
    required this.onSettingsChanged,
    required this.onHistoryAdd,
    required this.onHistoryClear,
  });

  final AppLanguage language;
  final FormulaSettings settings;
  final FormulaSettings? previousSettings;
  final List<HistoryEntry> history;
  final ValueChanged<AppLanguage> onLanguageChanged;
  final ValueChanged<FormulaSettings> onSettingsChanged;
  final ValueChanged<HistoryEntry> onHistoryAdd;
  final VoidCallback onHistoryClear;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final text = AppText(widget.language);
    final pages = [
      OilCalculatorPage(
        language: widget.language,
        settings: widget.settings,
        onHistoryAdd: widget.onHistoryAdd,
      ),
      PeanutOilCalculatorPage(
        language: widget.language,
        settings: widget.settings,
        onHistoryAdd: widget.onHistoryAdd,
      ),
      HistoryPage(
        language: widget.language,
        history: widget.history,
        onClear: widget.onHistoryClear,
      ),
      SettingsPage(
        language: widget.language,
        settings: widget.settings,
        previousSettings: widget.previousSettings,
        onLanguageChanged: widget.onLanguageChanged,
        onSettingsChanged: widget.onSettingsChanged,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(text.title),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        height: 92,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.water_drop_outlined),
            selectedIcon: const Icon(Icons.water_drop),
            label: text.oilTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grain_outlined),
            selectedIcon: const Icon(Icons.grain),
            label: text.peanutTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_outlined),
            selectedIcon: const Icon(Icons.history),
            label: text.historyTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: text.settingsTab,
          ),
        ],
      ),
    );
  }
}
