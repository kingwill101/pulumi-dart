// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern({
  /// Keyword regex for the custom pattern.
  final pulumi.Input<String?>? keywordRegex,

  /// Pattern description for the custom pattern.
  final pulumi.Input<String?>? patternDescription,

  /// Pattern name for the custom pattern.
  required final pulumi.Input<String> patternName,

  /// Pattern regex for the custom pattern. The format must follow JavaScript regex format.
  required final pulumi.Input<String> patternRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keywordRegex': ?keywordRegex,
      'patternDescription': ?patternDescription,
      'patternName': patternName,
      'patternRegex': patternRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keywordRegex: pulumi.decodeOptionalInput(
        map['keywordRegex'],
        pulumi.decodeString,
      ),
      patternDescription: pulumi.decodeOptionalInput(
        map['patternDescription'],
        pulumi.decodeString,
      ),
      patternName: pulumi.decodeInput(map['patternName'], pulumi.decodeString),
      patternRegex: pulumi.decodeInput(
        map['patternRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
