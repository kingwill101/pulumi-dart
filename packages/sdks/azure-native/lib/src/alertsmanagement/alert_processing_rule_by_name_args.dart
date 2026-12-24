// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_properties.dart';

/// {@template pulumi_alertsmanagement_alert_processing_rule_by_name_args_doc}
/// The set of arguments for AlertProcessingRuleByName.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_alert_processing_rule_by_name_args_doc}
class const AlertProcessingRuleByNameArgs({
  /// The name of the alert processing rule that needs to be fetched.
  final pulumi.Input<String?>? alertProcessingRuleName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Alert processing rule properties.
  final pulumi.Input<AlertProcessingRuleProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertProcessingRuleName': ?alertProcessingRuleName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertProcessingRuleName: pulumi.decodeOptionalInput(
        map['alertProcessingRuleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AlertProcessingRuleProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
