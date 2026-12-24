// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_properties_response.dart';
import 'standby_container_group_pool_elasticity_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStandbyContainerGroupPool.
class const GetStandbyContainerGroupPoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies container group properties of standby container group pools.
  final ContainerGroupPropertiesResponse? containerGroupProperties,

  /// Specifies elasticity profile of standby container group pools.
  final StandbyContainerGroupPoolElasticityProfileResponse? elasticityProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerGroupProperties': ?containerGroupProperties?.toMap(),
      'elasticityProfile': ?elasticityProfile?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerGroupProperties: pulumi.decodeNullableObject(
        map['containerGroupProperties'],
        ContainerGroupPropertiesResponse.fromMap,
      ),
      elasticityProfile: pulumi.decodeNullableObject(
        map['elasticityProfile'],
        StandbyContainerGroupPoolElasticityProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
