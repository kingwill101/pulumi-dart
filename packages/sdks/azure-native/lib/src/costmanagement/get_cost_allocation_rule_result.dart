// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_rule_properties_response.dart';

/// Result data returned by getCostAllocationRule.
class const GetCostAllocationRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure Resource Manager Id for the rule. This is a read ony value.
  final String? id,

  /// Name of the rule. This is a read only value.
  final String? name,

  /// Cost allocation rule properties
  final CostAllocationRulePropertiesResponse? properties,

  /// Resource type of the rule. This is a read only value of Microsoft.CostManagement/CostAllocationRule.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        CostAllocationRulePropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
