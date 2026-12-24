// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';

/// The Managed Network Group resource
class const ManagedNetworkGroupResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// Responsibility role under which this Managed Network Group will be created
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The collection of management groups covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? managementGroups,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Provisioning state of the ManagedNetwork resource.
  required final pulumi.Input<String> provisioningState,

  /// The collection of  subnets covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? subnets,

  /// The collection of subscriptions covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? subscriptions,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  required final pulumi.Input<String> type,

  /// The collection of virtual nets covered by the Managed Network
  final pulumi.Input<List<ResourceIdResponse>?>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': id,
      'kind': ?kind,
      'location': ?location,
      'managementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'provisioningState': provisioningState,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            subscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetworks: pulumi.decodeOptionalInput(
        map['virtualNetworks'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
    );
  }
}
