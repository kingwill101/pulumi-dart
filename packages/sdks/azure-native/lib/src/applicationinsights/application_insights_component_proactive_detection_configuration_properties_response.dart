// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_proactive_detection_configuration_properties_response_rule_definitions.dart';

/// Properties that define a ProactiveDetection configuration.
class const ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponse({
  /// Custom email addresses for this rule notifications
  final pulumi.Input<List<String>?>? customEmails,

  /// A flag that indicates whether this rule is enabled by the user
  final pulumi.Input<bool?>? enabled,

  /// The last time this rule was updated
  required final pulumi.Input<String> lastUpdatedTime,

  /// The rule name
  required final pulumi.Input<String> name,

  /// Static definitions of the ProactiveDetection configuration rule (same values for all components).
  final pulumi.Input<
    ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponseRuleDefinitions?
  >?
  ruleDefinitions,

  /// A flag that indicated whether notifications on this rule should be sent to subscription owners
  final pulumi.Input<bool?>? sendEmailsToSubscriptionOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEmails': ?customEmails,
      'enabled': ?enabled,
      'lastUpdatedTime': lastUpdatedTime,
      'name': name,
      'ruleDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponseRuleDefinitions,
            Map<String, dynamic>
          >(ruleDefinitions, (value) => value.toMap()),
      'sendEmailsToSubscriptionOwners': ?sendEmailsToSubscriptionOwners,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEmails: pulumi.decodeOptionalInput(
        map['customEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      lastUpdatedTime: pulumi.decodeInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ruleDefinitions: pulumi.decodeOptionalObjectInput(
        map['ruleDefinitions'],
        ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponseRuleDefinitions
            .fromMap,
      ),
      sendEmailsToSubscriptionOwners: pulumi.decodeOptionalInput(
        map['sendEmailsToSubscriptionOwners'],
        pulumi.decodeBool,
      ),
    );
  }
}
