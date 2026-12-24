// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';

/// Result data returned by getManagedNetworkGroup.
class const GetManagedNetworkGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Responsibility role under which this Managed Network Group will be created
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The collection of management groups covered by the Managed Network
  final List<ResourceIdResponse>? managementGroups,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the ManagedNetwork resource.
  final String? provisioningState,

  /// The collection of  subnets covered by the Managed Network
  final List<ResourceIdResponse>? subnets,

  /// The collection of subscriptions covered by the Managed Network
  final List<ResourceIdResponse>? subscriptions,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,

  /// The collection of virtual nets covered by the Managed Network
  final List<ResourceIdResponse>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'managementGroups': ?switch (managementGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'provisioningState': ?provisioningState,
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subscriptions': ?switch (subscriptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'virtualNetworks': ?switch (virtualNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ResourceIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementGroups: pulumi.decodeOptional(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      subscriptions: pulumi.decodeOptional(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworks: pulumi.decodeOptional(
        map['virtualNetworks'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
    );
  }
}
