// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAlertRuleResource.
class const GetAlertRuleResourceResult({
  /// The resource ID of the alert rule resource.
  final String? alertRuleResourceId,

  /// The template ID associated with alert rule resource.
  final String? alertRuleTemplateId,

  /// The alert rule template version.
  final String? alertRuleTemplateVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The properties with which the alert rule resource was created.
  final String? createdWithProperties,

  /// The creation time of the alert rule resource.
  final String? creationTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the alert rule resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleResourceId': ?alertRuleResourceId,
      'alertRuleTemplateId': ?alertRuleTemplateId,
      'alertRuleTemplateVersion': ?alertRuleTemplateVersion,
      'azureApiVersion': ?azureApiVersion,
      'createdWithProperties': ?createdWithProperties,
      'creationTime': ?creationTime,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleResourceId: pulumi.decodeOptional(
        map['alertRuleResourceId'],
        pulumi.decodeString,
      ),
      alertRuleTemplateId: pulumi.decodeOptional(
        map['alertRuleTemplateId'],
        pulumi.decodeString,
      ),
      alertRuleTemplateVersion: pulumi.decodeOptional(
        map['alertRuleTemplateVersion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdWithProperties: pulumi.decodeOptional(
        map['createdWithProperties'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
