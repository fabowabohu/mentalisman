import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'training_module.dart';

/// Loads the explanation of [module] in [languageCode], falling back to
/// English; null if there is none.
Future<String?> loadLearnText(
  TrainingModule module,
  String languageCode, {
  AssetBundle? bundle,
}) async {
  final b = bundle ?? rootBundle;
  for (final lang in {languageCode, 'en'}) {
    try {
      return await b.loadString(module.learnAsset(lang), cache: false);
    } on Object {
      // Try the next language.
    }
  }
  return null;
}

/// The "Learn" tab: explanation of the technique as Markdown.
class LearnView extends StatefulWidget {
  const LearnView({super.key, required this.module});

  final TrainingModule module;

  @override
  State<LearnView> createState() => _LearnViewState();
}

class _LearnViewState extends State<LearnView>
    with AutomaticKeepAliveClientMixin {
  Future<String?>? _text;
  String? _lang;

  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lang = Localizations.localeOf(context).languageCode;
    if (lang != _lang) {
      _lang = lang;
      _text = loadLearnText(widget.module, lang);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<String?>(
      future: _text,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final text = snap.data;
        return ListView(
          key: const Key('learnView'),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            if (text == null)
              Text(l10n.learnUnavailable)
            else
              MarkdownBody(
                data: text,
                styleSheet: markdownStyle(Theme.of(context)),
              ),
            const SizedBox(height: 24),
            Center(
              child: FilledButton.icon(
                key: const Key('startTraining'),
                icon: const Icon(Icons.fitness_center),
                label: Text(l10n.tabTrain),
                onPressed: () => DefaultTabController.of(context).animateTo(1),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Markdown styles from the app theme.
///
/// The package reads `package:flutter/material.dart`'s theme, which this app
/// (built on `material_ui`) does not provide; paddings and other defaults
/// come from its fallback, all text styles and colours from here.
MarkdownStyleSheet markdownStyle(ThemeData theme) {
  final t = theme.textTheme;
  final c = theme.colorScheme;
  final body = t.bodyLarge!.copyWith(height: 1.45);
  final mono = body.copyWith(
    fontFamily: 'monospace',
    fontSize: (body.fontSize ?? 16) * 0.9,
  );
  return MarkdownStyleSheet(
    a: body.copyWith(color: c.primary, decoration: TextDecoration.underline),
    p: body,
    code: mono.copyWith(backgroundColor: c.surfaceContainerHighest),
    h1: t.headlineSmall!.copyWith(color: c.onSurface),
    h2: t.titleLarge!.copyWith(color: c.primary, fontWeight: FontWeight.w600),
    h3: t.titleMedium!.copyWith(fontWeight: FontWeight.w600),
    h4: t.titleSmall,
    h5: t.titleSmall,
    h6: t.titleSmall,
    em: body.copyWith(fontStyle: FontStyle.italic),
    strong: body.copyWith(fontWeight: FontWeight.bold),
    del: body.copyWith(decoration: TextDecoration.lineThrough),
    blockquote: body,
    blockquoteDecoration: BoxDecoration(
      color: c.secondaryContainer,
      borderRadius: BorderRadius.circular(8),
    ),
    listBullet: body,
    checkbox: body.copyWith(color: c.primary),
    tableHead: body.copyWith(fontWeight: FontWeight.bold),
    tableBody: mono,
    tableBorder: TableBorder.all(color: c.outlineVariant),
    tableColumnWidth: const IntrinsicColumnWidth(),
    tableCellsPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    tableCellsDecoration: BoxDecoration(color: c.surface),
    codeblockDecoration: BoxDecoration(
      color: c.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
    ),
    horizontalRuleDecoration: BoxDecoration(
      border: Border(top: BorderSide(color: c.outlineVariant)),
    ),
  );
}
