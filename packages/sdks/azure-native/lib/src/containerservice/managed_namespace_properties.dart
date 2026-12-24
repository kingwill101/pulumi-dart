// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_policy.dart';
import 'resource_quota.dart';

/// The namespace properties for the fleet managed namespace.
class const ManagedNamespaceProperties({
  /// The annotations for the fleet managed namespace.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The default network policy for the fleet managed namespace.
  final pulumi.Input<NetworkPolicy?>? defaultNetworkPolicy,

  /// The default resource quota for the fleet managed namespace.
  final pulumi.Input<ResourceQuota?>? defaultResourceQuota,

  /// The labels for the fleet managed namespace.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'defaultNetworkPolicy':
          ?pulumi.Input.mapOptionalInputValue<NetworkPolicy, String>(
            defaultNetworkPolicy,
            (value) => value.wireValue,
          ),
      'defaultResourceQuota':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceQuota,
            Map<String, dynamic>
          >(defaultResourceQuota, (value) => value.toMap()),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultNetworkPolicy: pulumi.decodeEnumOptionalInput(
        map['defaultNetworkPolicy'],
        NetworkPolicy.fromValue,
      ),
      defaultResourceQuota: pulumi.decodeOptionalObjectInput(
        map['defaultResourceQuota'],
        ResourceQuota.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
