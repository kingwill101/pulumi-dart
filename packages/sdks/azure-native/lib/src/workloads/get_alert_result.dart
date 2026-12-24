// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_properties_response.dart';
import 'error_detail_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAlert.
class const GetAlertResult({
  /// Describes the properties of an alert.
  final AlertRulePropertiesResponse? alertRuleProperties,

  /// ID of the alert rule resource created.
  final String? alertRuleResourceId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines the alert instance errors.
  final ErrorDetailResponse? errors,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Name of provider instances associated with the alert.
  final List<String>? providerNames,

  /// The provider type for alert. For example, the value can be SapHana.
  final String? providerType,

  /// State of provisioning of the alert instance
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Name of the alert template from which it was created.
  final String? templateName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleProperties': ?alertRuleProperties?.toMap(),
      'alertRuleResourceId': ?alertRuleResourceId,
      'azureApiVersion': ?azureApiVersion,
      'errors': ?errors?.toMap(),
      'id': ?id,
      'name': ?name,
      'providerNames': ?providerNames,
      'providerType': ?providerType,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'templateName': ?templateName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleProperties: pulumi.decodeNullableObject(
        map['alertRuleProperties'],
        AlertRulePropertiesResponse.fromMap,
      ),
      alertRuleResourceId: pulumi.decodeOptional(
        map['alertRuleResourceId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        ErrorDetailResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerNames: pulumi.decodeOptional(
        map['providerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerType: pulumi.decodeOptional(
        map['providerType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      templateName: pulumi.decodeOptional(
        map['templateName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
