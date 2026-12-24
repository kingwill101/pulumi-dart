// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_tag_rules_properties_tag_rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTagRule.
class const GetTagRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the rule set.
  final String? id,

  /// Name of the rule set.
  final String? name,

  /// Properties of the monitoring tag rules.
  final MonitoringTagRulesPropertiesTagRuleResponse? properties,

  /// The system metadata relating to this resource
  final SystemDataResponse? systemData,

  /// The type of the rule set.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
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
        MonitoringTagRulesPropertiesTagRuleResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
