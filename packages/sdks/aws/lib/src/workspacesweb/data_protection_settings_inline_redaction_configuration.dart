// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_protection_settings_inline_redaction_configuration_inline_redaction_pattern.dart';

class const DataProtectionSettingsInlineRedactionConfiguration({
  /// Global confidence level for the inline redaction configuration. This indicates the certainty of data type matches in the redaction process. Values range from 1 (low confidence) to 3 (high confidence).
  final pulumi.Input<int?>? globalConfidenceLevel,

  /// Global enforced URL configuration for the inline redaction configuration.
  final pulumi.Input<List<String>?>? globalEnforcedUrls,

  /// Global exempt URL configuration for the inline redaction configuration.
  final pulumi.Input<List<String>?>? globalExemptUrls,

  /// Inline redaction patterns to be enabled for the inline redaction configuration. Detailed below.
  required final pulumi.Input<
    List<
      DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPattern
    >
  >
  inlineRedactionPatterns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalConfidenceLevel': ?globalConfidenceLevel,
      'globalEnforcedUrls': ?globalEnforcedUrls,
      'globalExemptUrls': ?globalExemptUrls,
      'inlineRedactionPatterns':
          pulumi.Input.mapInputValue<
            List<
              DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPattern
            >,
            List<Map<String, dynamic>>
          >(
            inlineRedactionPatterns,
            (value) =>
                pulumi.Input.encodeList<
                  DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalConfidenceLevel: pulumi.decodeOptionalInput(
        map['globalConfidenceLevel'],
        pulumi.decodeInt,
      ),
      globalEnforcedUrls: pulumi.decodeOptionalInput(
        map['globalEnforcedUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      globalExemptUrls: pulumi.decodeOptionalInput(
        map['globalExemptUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inlineRedactionPatterns: pulumi.decodeInput(
        map['inlineRedactionPatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPattern
              .fromMap,
        ),
      ),
    );
  }
}
