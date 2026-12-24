// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_assignment_filter_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConfigurationAssignmentsForResourceGroup.
class const GetConfigurationAssignmentsForResourceGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties of the configuration assignment
  final ConfigurationAssignmentFilterPropertiesResponse? filter,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Location of the resource
  final String? location,

  /// The maintenance configuration Id
  final String? maintenanceConfigurationId,

  /// The name of the resource
  final String? name,

  /// The unique resourceId
  final String? resourceId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'name': ?name,
      'resourceId': ?resourceId,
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
      filter: pulumi.decodeNullableObject(
        map['filter'],
        ConfigurationAssignmentFilterPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceConfigurationId: pulumi.decodeOptional(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
