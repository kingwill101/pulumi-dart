// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope.dart';

/// {@template pulumi_managednetwork_managed_network_args_doc}
/// The set of arguments for ManagedNetwork.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_managed_network_args_doc}
class const ManagedNetworkArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the Managed Network.
  final pulumi.Input<String?>? managedNetworkName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The collection of management groups, subscriptions, virtual networks, and subnets by the Managed Network. This is a read-only property that is reflective of all ScopeAssignments for this Managed Network
  final pulumi.Input<Scope?>? scope,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedNetworkName': ?managedNetworkName,
      'resourceGroupName': resourceGroupName,
      'scope': ?pulumi.Input.mapOptionalInputValue<Scope, Map<String, dynamic>>(
        scope,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetworkName: pulumi.decodeOptionalInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(map['scope'], Scope.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
