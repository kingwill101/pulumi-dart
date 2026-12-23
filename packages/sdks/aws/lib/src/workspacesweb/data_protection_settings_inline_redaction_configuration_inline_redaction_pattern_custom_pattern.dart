// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern {
  /// Keyword regex for the custom pattern.
  final pulumi.Input<String?>? keywordRegex;
  /// Pattern description for the custom pattern.
  final pulumi.Input<String?>? patternDescription;
  /// Pattern name for the custom pattern.
  final pulumi.Input<String> patternName;
  /// Pattern regex for the custom pattern. The format must follow JavaScript regex format.
  final pulumi.Input<String> patternRegex;

  /// Creates a new [DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern].
  /// [keywordRegex] Keyword regex for the custom pattern.
  /// [patternDescription] Pattern description for the custom pattern.
  /// [patternName] Pattern name for the custom pattern.
  /// [patternRegex] Pattern regex for the custom pattern. The format must follow JavaScript regex format.
  const DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern({
    this.keywordRegex,
    this.patternDescription,
    required this.patternName,
    required this.patternRegex,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keywordRegex': ?keywordRegex,
      'patternDescription': ?patternDescription,
      'patternName': patternName,
      'patternRegex': patternRegex,
    };
  }

  factory DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern.fromMap(Map<String, dynamic> map) {
    return DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern(
      keywordRegex: (() { final guardedValue = map['keywordRegex']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      patternDescription: (() { final guardedValue = map['patternDescription']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      patternName: pulumi.Input.fromValue(map['patternName'] as String),
      patternRegex: pulumi.Input.fromValue(map['patternRegex'] as String),
    );
  }
}
