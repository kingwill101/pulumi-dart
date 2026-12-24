// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserExtensionFieldExtractorsPreprocessConfig({
  /// GROK Regex to extract the structured part of the log.
  /// syntax documentation:
  /// www.elastic.co/guide/en/logstash/current/plugins-filters-grok.html
  final pulumi.Input<String?>? grokRegex,

  /// Target field name for the structured part of the log.
  /// This should match a SEMANTIC identifier from the grok expression.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grokRegex': ?grokRegex, 'target': ?target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grokRegex: pulumi.decodeOptionalInput(
        map['grokRegex'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
