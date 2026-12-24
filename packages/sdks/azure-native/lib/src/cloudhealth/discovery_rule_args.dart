// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_rule_properties.dart';

/// {@template pulumi_cloudhealth_discovery_rule_args_doc}
/// The set of arguments for DiscoveryRule.
/// {@endtemplate}
/// {@macro pulumi_cloudhealth_discovery_rule_args_doc}
class const DiscoveryRuleArgs({
  /// Name of the discovery rule. Must be unique within a health model.
  final pulumi.Input<String?>? discoveryRuleName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DiscoveryRuleProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryRuleName': ?discoveryRuleName,
      'healthModelName': healthModelName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryRuleName: pulumi.decodeOptionalInput(
        map['discoveryRuleName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DiscoveryRuleProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
