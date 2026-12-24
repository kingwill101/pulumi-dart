// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getEnclaveConnection.
class const GetEnclaveConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Community Resource Id.
  final String? communityResourceId,

  /// Destination Endpoint Resource Id.
  final String? destinationEndpointId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning State.
  final String? provisioningState,

  /// List of resource ids modified by enclave Connections.
  final List<String>? resourceCollection,

  /// Source CIDR.
  final String? sourceCidr,

  /// Source Resource Id.
  final String? sourceResourceId,

  /// The state of the enclaveConnection.
  final String? state,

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
      'communityResourceId': ?communityResourceId,
      'destinationEndpointId': ?destinationEndpointId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceCollection': ?resourceCollection,
      'sourceCidr': ?sourceCidr,
      'sourceResourceId': ?sourceResourceId,
      'state': ?state,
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
      communityResourceId: pulumi.decodeOptional(
        map['communityResourceId'],
        pulumi.decodeString,
      ),
      destinationEndpointId: pulumi.decodeOptional(
        map['destinationEndpointId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceCollection: pulumi.decodeOptional(
        map['resourceCollection'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceCidr: pulumi.decodeOptional(map['sourceCidr'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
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
