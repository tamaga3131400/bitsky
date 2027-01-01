import 'dart:async';

import 'package:bitsky/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'about_section.g.dart';

@riverpod
Future<String> appVersion(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;

class AboutSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final version = ref.watch(appVersionProvider).value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.aboutSection, style: Theme.of(context).textTheme.titleSmall),
        for (final (icon, title, hint, address) in [
          (
            Icons.privacy_tip_outlined,
            l10n.aboutPrivacy,
            l10n.aboutPrivacyHint,
            switch (l10n.localeName) {
              'de' => 'https://bitsky.de/datenschutz/',
              'tr' => 'https://bitsky.de/tr/mahremiyet/',
              _ => 'https://bitsky.de/en/privacy/',
            },
          ),
          (
            Icons.code,
            l10n.aboutSource,
            l10n.aboutSourceHint,
            'https://github.com/tamaga3131400/bitsky',
          ),
        ])
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(icon),
            title: Text(title),
            subtitle: Text(hint),
            trailing: const Icon(Icons.open_in_new, size: 20),
            onTap: () => unawaited(
              launchUrl(
                Uri.parse(address),
                mode: LaunchMode.externalApplication,
              ),
            ),
          ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.description_outlined),
          title: Text(l10n.aboutLicenses),
          subtitle: Text(l10n.aboutLicensesHint),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showLicensePage(
            context: context,
            applicationName: 'Bitsky',
            applicationVersion: version,
            applicationLegalese: '© 2026 Tarik Zengin, MIT',
          ),
        ),
        if (version != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.aboutVersion(version),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}
