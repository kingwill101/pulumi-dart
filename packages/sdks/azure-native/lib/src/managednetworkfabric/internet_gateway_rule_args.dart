// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_properties.dart';

/// {@template pulumi_managednetworkfabric_internet_gateway_rule_args_doc}
/// The set of arguments for InternetGatewayRule.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_internet_gateway_rule_args_doc}
class const InternetGatewayRuleArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the Internet Gateway rule.
  final pulumi.Input<String?>? internetGatewayRuleName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Rules for the InternetGateways
  required final pulumi.Input<RuleProperties> ruleProperties,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'internetGatewayRuleName': ?internetGatewayRuleName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'ruleProperties':
          pulumi.Input.mapInputValue<RuleProperties, Map<String, dynamic>>(
            ruleProperties,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      internetGatewayRuleName: pulumi.decodeOptionalInput(
        map['internetGatewayRuleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleProperties: pulumi.decodeObjectInput(
        map['ruleProperties'],
        RuleProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
