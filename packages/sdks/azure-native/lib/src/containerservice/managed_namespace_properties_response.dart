// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_policy_response.dart';
import 'resource_quota_response.dart';

/// The namespace properties for the fleet managed namespace.
class const ManagedNamespacePropertiesResponse({
  /// The annotations for the fleet managed namespace.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The default network policy for the fleet managed namespace.
  final pulumi.Input<NetworkPolicyResponse?>? defaultNetworkPolicy,

  /// The default resource quota for the fleet managed namespace.
  final pulumi.Input<ResourceQuotaResponse?>? defaultResourceQuota,

  /// The labels for the fleet managed namespace.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'defaultNetworkPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicyResponse,
            Map<String, dynamic>
          >(defaultNetworkPolicy, (value) => value.toMap()),
      'defaultResourceQuota':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceQuotaResponse,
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
      defaultNetworkPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultNetworkPolicy'],
        NetworkPolicyResponse.fromMap,
      ),
      defaultResourceQuota: pulumi.decodeOptionalObjectInput(
        map['defaultResourceQuota'],
        ResourceQuotaResponse.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
