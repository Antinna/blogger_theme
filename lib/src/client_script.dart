import 'dart:io';

import 'package:path/path.dart' as p;

import 'framework/framework.dart';

/// Loads a Dart script from disk and compiles it to JavaScript,
/// or renders an inline JavaScript block.
///
/// Compilation happens when [build] is evaluated.
class BClientScript extends Component {
  final String? scriptPath;
  final String? inlineCode;
  final bool contentInCDATA;
  final Map<String, String>? attributes;

  const BClientScript(
    this.scriptPath, {
    this.contentInCDATA = true,
    this.attributes,
  }) : inlineCode = null;

  const BClientScript.inline(
    this.inlineCode, {
    this.contentInCDATA = true,
    this.attributes,
  }) : scriptPath = null;

  @override
  Iterable<Component> build() {
    final code = inlineCode ?? _compile(scriptPath!);

    return [
      CustomDomComponent(
        'script',
        {'type': 'text/javascript', ...?attributes},
        [
          if (contentInCDATA) const RawText('//<![CDATA[\n'),

          Text(code, escape: false),

          if (contentInCDATA) const RawText('\n//]]>'),
        ],
      ),
    ];
  }

  static String _compile(String path) {
    final fullPath = p.absolute(path);
    final source = File(fullPath);

    if (!source.existsSync()) {
      throw FileSystemException('Dart client script not found', fullPath);
    }

    final tempDir = Directory.systemTemp.createTempSync('dart_compile_');

    final output = p.join(tempDir.path, 'out.js');

    try {
      final result = Process.runSync('dart', [
        'compile',
        'js',
        fullPath,
        '-o',
        output,
      ]);

      if (result.exitCode != 0) {
        throw ProcessException(
          'dart',
          ['compile', 'js', fullPath, '-o', output],
          '${result.stderr}',
          result.exitCode,
        );
      }

      return File(output).readAsStringSync();
    } finally {
      tempDir.deleteSync(recursive: true);
    }
  }
}
