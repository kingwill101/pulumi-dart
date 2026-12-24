// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id.dart';

/// {@template pulumi_managednetwork_managed_network_group_args_doc}
/// The set of arguments for ManagedNetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_managed_network_group_args_doc}
class const ManagedNetworkGroupArgs({
  /// Responsibility role under which this Managed Network Group will be created
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the Managed Network Group.
  final pulumi.Input<String?>? managedNetworkGroupName,

  /// The name of the Managed Network.
  required final pulumi.Input<String> managedNetworkName,

  /// The collection of management groups covered by the Managed Network
  final pulumi.Input<List<ResourceId>?>? managementGroups,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The collection of  subnets covered by the Managed Network
  final pulumi.Input<List<ResourceId>?>? subnets,

  /// The collection of subscriptions covered by the Managed Network
  final pulumi.Input<List<ResourceId>?>? subscriptions,

  /// The collection of virtual nets covered by the Managed Network
  final pulumi.Input<List<ResourceId>?>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'location': ?location,
      'managedNetworkGroupName': ?managedNetworkGroupName,
      'managedNetworkName': managedNetworkName,
      'managementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            subscriptions,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            virtualNetworks,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetworkGroupName: pulumi.decodeOptionalInput(
        map['managedNetworkGroupName'],
        pulumi.decodeString,
      ),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
      virtualNetworks: pulumi.decodeOptionalInput(
        map['virtualNetworks'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
    );
  }
}
