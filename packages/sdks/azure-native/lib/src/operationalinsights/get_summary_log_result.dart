// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_definition_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSummaryLog.
class const GetSummaryLogResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of the Summary rule.
  final String? description,

  /// The display name of the Summary rule.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates if Summary rule is active. If not, Summary rule execution stops.
  final bool? isActive,

  /// The name of the resource
  final String? name,

  /// Summary rule is in provisioning state. If set to 'updating' or 'deleting', indicates a resource lock due to an ongoing operation, preventing any update to the Summary rule until the operation is complete.
  final String? provisioningState,

  /// Rule definition parameters.
  final RuleDefinitionResponse? ruleDefinition,

  /// SummaryRules rule type: User.
  final String? ruleType,

  /// Indicates the reason for rule deactivation.
  final String? statusCode,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'isActive': ?isActive,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'ruleDefinition': ?ruleDefinition?.toMap(),
      'ruleType': ?ruleType,
      'statusCode': ?statusCode,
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isActive: pulumi.decodeOptional(map['isActive'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleDefinition: pulumi.decodeNullableObject(
        map['ruleDefinition'],
        RuleDefinitionResponse.fromMap,
      ),
      ruleType: pulumi.decodeOptional(map['ruleType'], pulumi.decodeString),
      statusCode: pulumi.decodeOptional(map['statusCode'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
