import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Uygulama tema modu (açık / koyu). In-memory; yeniden başlatmada açık başlar.
final themeModeProvider =
    StateProvider<ThemeMode>((ref) => ThemeMode.light);