// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigDateTimeConverter({
  /// Specifies the locale of the source field. Defaults to `locale.ROOT`.
  final pulumi.Input<String?>? locale,

  /// Specifies the list of patterns to match against the `source` field.
  required final pulumi.Input<List<String>> matchPatterns,

  /// Specifies the key to apply the date conversion to.
  required final pulumi.Input<String> source,

  /// Specifies the time zone of the source field. Defaults to `UTC`.
  final pulumi.Input<String?>? sourceTimezone,

  /// Specifies the JSON field to store the result in.
  required final pulumi.Input<String> target,

  /// Specifies the datetime format to use for the converted data in the target field. Defaults to `yyyy-MM-dd'T'HH:mm:ss.SSS'Z`.
  final pulumi.Input<String?>? targetFormat,

  /// Specifies the time zone of the target field. Defaults to `UTC`.
  final pulumi.Input<String?>? targetTimezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locale': ?locale,
      'matchPatterns': matchPatterns,
      'source': source,
      'sourceTimezone': ?sourceTimezone,
      'target': target,
      'targetFormat': ?targetFormat,
      'targetTimezone': ?targetTimezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      matchPatterns: pulumi.decodeInput(
        map['matchPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceTimezone: pulumi.decodeOptionalInput(
        map['sourceTimezone'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      targetFormat: pulumi.decodeOptionalInput(
        map['targetFormat'],
        pulumi.decodeString,
      ),
      targetTimezone: pulumi.decodeOptionalInput(
        map['targetTimezone'],
        pulumi.decodeString,
      ),
    );
  }
}
