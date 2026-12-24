// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_policies.dart';
import 'resource_quota.dart';

/// Properties of a namespace managed by ARM
class const NamespaceProperties({
  /// Action if Kubernetes namespace with same name already exists.
  final pulumi.Input<dynamic>? adoptionPolicy,

  /// The annotations of managed namespace.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The default network policy enforced upon the namespace. Customers can have other Kubernetes network policy objects under the namespace. All the network policies will be enforced.
  final pulumi.Input<NetworkPolicies?>? defaultNetworkPolicy,

  /// The default resource quota enforced upon the namespace. Customers can have other Kubernetes resource quota objects under the namespace. All the resource quotas will be enforced.
  final pulumi.Input<ResourceQuota?>? defaultResourceQuota,

  /// Delete options of a namespace.
  final pulumi.Input<dynamic>? deletePolicy,

  /// The labels of managed namespace.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoptionPolicy': ?adoptionPolicy,
      'annotations': ?annotations,
      'defaultNetworkPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicies,
            Map<String, dynamic>
          >(defaultNetworkPolicy, (value) => value.toMap()),
      'defaultResourceQuota':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceQuota,
            Map<String, dynamic>
          >(defaultResourceQuota, (value) => value.toMap()),
      'deletePolicy': ?deletePolicy,
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoptionPolicy: pulumi.decodeOptionalInput(
        map['adoptionPolicy'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultNetworkPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultNetworkPolicy'],
        NetworkPolicies.fromMap,
      ),
      defaultResourceQuota: pulumi.decodeOptionalObjectInput(
        map['defaultResourceQuota'],
        ResourceQuota.fromMap,
      ),
      deletePolicy: pulumi.decodeOptionalInput(
        map['deletePolicy'],
        (value) => value,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
