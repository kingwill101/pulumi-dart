// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_wildfire_analysis_profile_wildfire_inline_cloud_analysis_rule_custom_file_types.dart';

class const SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRule({
  /// The action to take when a rule is matched.
  /// Possible values are: `ALLOW`, `DENY`, `ALERT`.
  required final pulumi.Input<String> action,

  /// Defines the custom file types to match for a rule. The API will only accept this if `fileSelectionMode` is set to `CUSTOM_FILE_TYPES`
  /// Structure is documented below.
  final pulumi.Input<
    SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRuleCustomFileTypes?
  >?
  customFileTypes,

  /// Direction of traffic to match for a rule.
  /// Possible values are: `UPLOAD`, `DOWNLOAD`, `BOTH`.
  required final pulumi.Input<String> direction,

  /// Defines the file selection mode for a rule.
  /// Possible values are: `ALL_FILE_TYPES`, `CUSTOM_FILE_TYPES`.
  required final pulumi.Input<String> fileSelectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'customFileTypes':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRuleCustomFileTypes,
            Map<String, dynamic>
          >(customFileTypes, (value) => value.toMap()),
      'direction': direction,
      'fileSelectionMode': fileSelectionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      customFileTypes: pulumi.decodeOptionalObjectInput(
        map['customFileTypes'],
        SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRuleCustomFileTypes
            .fromMap,
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      fileSelectionMode: pulumi.decodeInput(
        map['fileSelectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
