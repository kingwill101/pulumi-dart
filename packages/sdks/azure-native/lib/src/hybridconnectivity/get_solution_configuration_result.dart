// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSolutionConfiguration.
class const GetSolutionConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The last time resources were inventoried
  final String? lastSyncTime,

  /// The name of the resource
  final String? name,

  /// The resource provisioning state.
  final String? provisioningState,

  /// Solution settings
  final Map<String, String>? solutionSettings,

  /// The type of the solution
  final String? solutionType,

  /// The status of solution configurations
  final String? status,

  /// The detailed message of status details
  final String? statusDetails,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'lastSyncTime': ?lastSyncTime,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'solutionSettings': ?solutionSettings,
      'solutionType': ?solutionType,
      'status': ?status,
      'statusDetails': ?statusDetails,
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
      lastSyncTime: pulumi.decodeOptional(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      solutionSettings: pulumi.decodeOptional(
        map['solutionSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      solutionType: pulumi.decodeOptional(
        map['solutionType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeOptional(
        map['statusDetails'],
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
