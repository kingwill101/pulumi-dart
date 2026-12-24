// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Static definitions of the ProactiveDetection configuration rule (same values for all components).
class const ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponseRuleDefinitions({
  /// The rule description
  final pulumi.Input<String?>? description,

  /// The rule name as it is displayed in UI
  final pulumi.Input<String?>? displayName,

  /// URL which displays additional info about the proactive detection rule
  final pulumi.Input<String?>? helpUrl,

  /// A flag indicating whether the rule is enabled by default
  final pulumi.Input<bool?>? isEnabledByDefault,

  /// A flag indicating whether the rule is hidden (from the UI)
  final pulumi.Input<bool?>? isHidden,

  /// A flag indicating whether the rule is in preview
  final pulumi.Input<bool?>? isInPreview,

  /// The rule name
  final pulumi.Input<String?>? name,

  /// A flag indicating whether email notifications are supported for detections for this rule
  final pulumi.Input<bool?>? supportsEmailNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'helpUrl': ?helpUrl,
      'isEnabledByDefault': ?isEnabledByDefault,
      'isHidden': ?isHidden,
      'isInPreview': ?isInPreview,
      'name': ?name,
      'supportsEmailNotifications': ?supportsEmailNotifications,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      helpUrl: pulumi.decodeOptionalInput(map['helpUrl'], pulumi.decodeString),
      isEnabledByDefault: pulumi.decodeOptionalInput(
        map['isEnabledByDefault'],
        pulumi.decodeBool,
      ),
      isHidden: pulumi.decodeOptionalInput(map['isHidden'], pulumi.decodeBool),
      isInPreview: pulumi.decodeOptionalInput(
        map['isInPreview'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      supportsEmailNotifications: pulumi.decodeOptionalInput(
        map['supportsEmailNotifications'],
        pulumi.decodeBool,
      ),
    );
  }
}
