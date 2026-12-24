// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'health_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProviderInstance.
class const GetProviderInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines the provider instance errors.
  final ErrorDetailResponse? errors,

  /// Resource health details
  final HealthResponse? health,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Defines the provider specific properties.
  final dynamic providerSettings,

  /// State of provisioning of the provider instance
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errors': ?errors?.toMap(),
      'health': ?health?.toMap(),
      'id': ?id,
      'name': ?name,
      'providerSettings': ?providerSettings,
      'provisioningState': ?provisioningState,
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
      errors: pulumi.decodeNullableObject(
        map['errors'],
        ErrorDetailResponse.fromMap,
      ),
      health: pulumi.decodeNullableObject(
        map['health'],
        HealthResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerSettings: pulumi.decodeOptional(
        map['providerSettings'],
        (value) => value,
      ),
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
