// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_proactive_detection_configuration_properties_rule_definitions.dart';

/// {@template pulumi_applicationinsights_proactive_detection_configuration_args_doc}
/// The set of arguments for ProactiveDetectionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_proactive_detection_configuration_args_doc}
class const ProactiveDetectionConfigurationArgs({
  /// The ProactiveDetection configuration ID. This is unique within a Application Insights component.
  final pulumi.Input<String?>? configurationId,

  /// Custom email addresses for this rule notifications
  final pulumi.Input<List<String>?>? customEmails,

  /// A flag that indicates whether this rule is enabled by the user
  final pulumi.Input<bool?>? enabled,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// Azure resource name
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,

  /// Static definitions of the ProactiveDetection configuration rule (same values for all components).
  final pulumi.Input<
    ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesRuleDefinitions?
  >?
  ruleDefinitions,

  /// A flag that indicated whether notifications on this rule should be sent to subscription owners
  final pulumi.Input<bool?>? sendEmailsToSubscriptionOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationId': ?configurationId,
      'customEmails': ?customEmails,
      'enabled': ?enabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'ruleDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesRuleDefinitions,
            Map<String, dynamic>
          >(ruleDefinitions, (value) => value.toMap()),
      'sendEmailsToSubscriptionOwners': ?sendEmailsToSubscriptionOwners,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationId: pulumi.decodeOptionalInput(
        map['configurationId'],
        pulumi.decodeString,
      ),
      customEmails: pulumi.decodeOptionalInput(
        map['customEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      ruleDefinitions: pulumi.decodeOptionalObjectInput(
        map['ruleDefinitions'],
        ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesRuleDefinitions
            .fromMap,
      ),
      sendEmailsToSubscriptionOwners: pulumi.decodeOptionalInput(
        map['sendEmailsToSubscriptionOwners'],
        pulumi.decodeBool,
      ),
    );
  }
}
