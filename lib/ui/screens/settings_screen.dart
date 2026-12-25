import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/demo/demo_store.dart';
import '../../core/l10n/l10n.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import 'login_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final store = DemoStore.instance;
    if (store.demoMode) {
      store.setDemoMode(false);
      ref.read(demoModeProvider.notifier).state = false;
    } else {
      try {
        await ref.read(authRepositoryProvider).logout();
      } catch (_) {}
    }
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Future<void> _deleteAccount(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(L10n.t('confirm_delete_title')),
        content: Text(L10n.t('confirm_delete_body')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(L10n.t('myreqs_cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(L10n.t('myreqs_delete'))),
        ],
      ),
    );
    if (ok != true) return;
    final store = DemoStore.instance;
    if (!store.demoMode) {
      try {
        await ref.read(authRepositoryProvider).logout();
      } catch (_) {}
    }
    await store.clearAll();
    ref.read(demoModeProvider.notifier).state = false;
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _showInfo(BuildContext context, String title, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: SingleChildScrollView(
          child: Text(body, style: const TextStyle(height: 1.5)),
        ),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(L10n.t('ok'))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = AppColors.isDark(context);
    final text = AppColors.textOf(context);
    return Scaffold(
      appBar: AppBar(title: Text(L10n.t('settings_title'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceOf(context),
              borderRadius: BorderRadius.circular(14),
            ),
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_rounded, color: AppColors.primary),
              title: Text(
                L10n.t('dark_theme'),
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: text),
              ),
              value: isDark,
              onChanged: (v) {
                DemoStore.instance.setThemeMode(v ? 'dark' : 'light');
                ref.read(themeModeProvider.notifier).state =
                    v ? ThemeMode.dark : ThemeMode.light;
              },
            ),
          ),
          const SizedBox(height: 10),
          _tile(
            context,
            Icons.language_rounded,
            L10n.t('lang'),
            '${L10n.currentLocaleName} · ${L10n.t('lang_options')}',
            () {
              final newLocale = L10n.currentLocale == 'tr' ? 'en' : 'tr';
              L10n.setLocale(newLocale);
              DemoStore.instance.setLocale(newLocale);
              ref.read(localeProvider.notifier).state = newLocale;
            },
          ),
          _tile(context, Icons.privacy_tip_rounded, L10n.t('privacy_title'),
              L10n.t('privacy_subtitle'), () {
            _showInfo(
              context,
              L10n.t('privacy_title'),
              L10n.t('privacy_body'),
            );
          }),
          _tile(context, Icons.help_rounded, L10n.t('help_title'), L10n.t('help_subtitle'), () {
            _showInfo(
              context,
              L10n.t('help_title'),
              L10n.t('help_body'),
            );
          }),
          _tile(context, Icons.info_rounded, L10n.t('about_title'), L10n.t('about_subtitle'), () {
            _showInfo(
              context,
              L10n.t('about_title'),
              L10n.t('about_body'),
            );
          }),
          const SizedBox(height: 8),
          _tile(context, Icons.logout_rounded, L10n.t('logout'), '', () => _logout(context, ref)),
          _tile(
            context,
            Icons.delete_forever_rounded,
            L10n.t('delete_account'),
            L10n.t('delete_sub'),
            () => _deleteAccount(context, ref),
            danger: true,
          ),
        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    bool danger = false,
  }) {
    final text = AppColors.textOf(context);
    final muted = AppColors.mutedOf(context);
    const dangerColor = Color(0xFFC62828);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceOf(context),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: Icon(icon, color: danger ? dangerColor : AppColors.primary),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: danger ? dangerColor : text,
          ),
        ),
        subtitle: subtitle.isEmpty
            ? null
            : Text(subtitle, style: TextStyle(fontSize: 12, color: muted)),
        trailing: Icon(Icons.chevron_right_rounded, color: muted),
        onTap: onTap,
      ),
    );
  }
}