// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_protection_settings_inline_redaction_configuration_inline_redaction_pattern_custom_pattern.dart';
import 'data_protection_settings_inline_redaction_configuration_inline_redaction_pattern_redaction_place_holder.dart';

class const DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPattern({
  /// Built-in pattern from the list of preconfigured patterns. Either a `customPattern` or `builtInPatternId` is required.
  final pulumi.Input<String?>? builtInPatternId,

  /// Confidence level for inline redaction pattern. This indicates the certainty of data type matches in the redaction process. Values range from 1 (low confidence) to 3 (high confidence).
  final pulumi.Input<int?>? confidenceLevel,

  /// Configuration for a custom pattern. Either a `customPattern` or `builtInPatternId` is required. Detailed below.
  final pulumi.Input<
    DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern?
  >?
  customPattern,

  /// Enforced URL configuration for the inline redaction pattern.
  final pulumi.Input<List<String>?>? enforcedUrls,

  /// Exempt URL configuration for the inline redaction pattern.
  final pulumi.Input<List<String>?>? exemptUrls,

  /// Redaction placeholder that will replace the redacted text in session. Detailed below.
  final pulumi.Input<
    List<
      DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternRedactionPlaceHolder
    >?
  >?
  redactionPlaceHolders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInPatternId': ?builtInPatternId,
      'confidenceLevel': ?confidenceLevel,
      'customPattern':
          ?pulumi.Input.mapOptionalInputValue<
            DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern,
            Map<String, dynamic>
          >(customPattern, (value) => value.toMap()),
      'enforcedUrls': ?enforcedUrls,
      'exemptUrls': ?exemptUrls,
      'redactionPlaceHolders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternRedactionPlaceHolder
            >,
            List<Map<String, dynamic>>
          >(
            redactionPlaceHolders,
            (value) =>
                pulumi.Input.encodeList<
                  DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternRedactionPlaceHolder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInPatternId: pulumi.decodeOptionalInput(
        map['builtInPatternId'],
        pulumi.decodeString,
      ),
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        pulumi.decodeInt,
      ),
      customPattern: pulumi.decodeOptionalObjectInput(
        map['customPattern'],
        DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternCustomPattern
            .fromMap,
      ),
      enforcedUrls: pulumi.decodeOptionalInput(
        map['enforcedUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exemptUrls: pulumi.decodeOptionalInput(
        map['exemptUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redactionPlaceHolders: pulumi.decodeOptionalInput(
        map['redactionPlaceHolders'],
        (value) => pulumi.decodeObjectList(
          value,
          DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternRedactionPlaceHolder
              .fromMap,
        ),
      ),
    );
  }
}
