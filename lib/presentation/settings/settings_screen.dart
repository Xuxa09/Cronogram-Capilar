import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../common/widgets/pressable_scale.dart';
import 'settings_view_model.dart';
import '../../core/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

// === Settings Screen ===
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.watch<SettingsViewModel>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          _buildSection(context, l10n.appearance, [
            _buildThemeTile(context, vm, l10n),
          ]),
          const SizedBox(height: AppSpacing.md),
          _buildSection(context, l10n.language, [
            _buildLanguageTile(context, vm),
          ]),
          const SizedBox(height: AppSpacing.md),
          _buildSection(context, l10n.notifications, [
            _buildNotificationTile(context, vm, l10n),
          ]),
          const SizedBox(height: AppSpacing.md),
          _buildSection(context, '', [
            _buildActionTile(context, Icons.star_rounded,
                l10n.rateApp, _rateApp),
            _buildActionTile(context, Icons.share_rounded,
                l10n.shareApp, () => _shareApp(l10n)),
            _buildActionTile(context, Icons.mail_outline_rounded,
                l10n.feedback, _sendFeedback),
          ]),
          const SizedBox(height: AppSpacing.md),
          _buildSection(context, '', [
            _buildActionTile(context, Icons.privacy_tip_outlined,
                l10n.privacyPolicy, _openPrivacy),
            _buildActionTile(context, Icons.description_outlined,
                l10n.termsOfService, _openTerms),
          ]),
          const SizedBox(height: AppSpacing.lg),
          _buildVersionInfo(context, l10n),
        ],
      ),
    );
  }

  // === Widgets ===
  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Text(title, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
        ],
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildThemeTile(
    BuildContext context,
    SettingsViewModel vm,
    AppLocalizations l10n,
  ) {
    final modes = <ThemeMode, ({String label, IconData icon})>{
      ThemeMode.system: (label: l10n.systemMode, icon: Icons.phone_android),
      ThemeMode.light: (label: l10n.lightMode, icon: Icons.light_mode),
      ThemeMode.dark: (label: l10n.darkMode, icon: Icons.dark_mode),
    };
    final current = modes[vm.themeMode]!;

    return ListTile(
      leading: const Icon(Icons.palette_rounded, color: AppColors.primary),
      title: Text(l10n.appearance),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(current.icon, size: 18, color: context.colors.textSecondary),
          const SizedBox(width: AppSpacing.xs),
          Text(current.label),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: Theme.of(context).cardTheme.color,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (_) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: modes.entries.map((entry) {
                final isSelected = vm.themeMode == entry.key;
                return ListTile(
                  leading: Icon(entry.value.icon),
                  title: Text(entry.value.label),
                  trailing: isSelected
                      ? const Icon(Icons.check_rounded,
                          color: AppColors.primary)
                      : null,
                  onTap: () {
                    vm.setThemeMode(entry.key);
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLanguageTile(BuildContext context, SettingsViewModel vm) {
    final languages = {
      'pt': 'Português',
      'en': 'English',
      'es': 'Español',
    };
    final currentLang = vm.locale?.languageCode ?? 'en';

    return ListTile(
      leading: const Icon(Icons.language_rounded, color: AppColors.primary),
      title: Text(languages[currentLang] ?? 'English'),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: Theme.of(context).cardTheme.color,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (_) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: languages.entries.map((entry) {
                final isSelected = currentLang == entry.key;
                return ListTile(
                  title: Text(entry.value),
                  trailing: isSelected
                      ? const Icon(Icons.check_rounded, color: AppColors.primary)
                      : null,
                  onTap: () {
                    vm.setLocale(Locale(entry.key));
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotificationTile(
    BuildContext context,
    SettingsViewModel vm,
    AppLocalizations l10n,
  ) {
    return SwitchListTile(
      secondary: const Icon(Icons.notifications_rounded, color: AppColors.primary),
      title: Text(l10n.notifications),
      value: vm.notificationsEnabled,
      onChanged: vm.toggleNotifications,
      activeColor: AppColors.primary,
    );
  }

  Widget _buildActionTile(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return PressableScale(
      onPressed: onTap,
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right_rounded, size: 20),
      ),
    );
  }

  Widget _buildVersionInfo(BuildContext context, AppLocalizations l10n) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final version = snapshot.data?.version ?? '1.0.0';
        return Center(
          child: Text(
            l10n.version(version),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        );
      },
    );
  }

  // === Actions ===
  void _rateApp() async {
    final inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      inAppReview.requestReview();
    }
  }

  void _shareApp(AppLocalizations l10n) {
    Share.share(l10n.shareAppMessage);
  }

  void _sendFeedback() {
    launchUrl(Uri.parse('mailto:joaofcosta1998@gmail.com?subject=Cronograma Capilar Feedback'));
  }

  void _openPrivacy() {
    launchUrl(Uri.parse('https://gambitstudio.com/privacy'));
  }

  void _openTerms() {
    launchUrl(Uri.parse('https://gambitstudio.com/terms'));
  }
}
