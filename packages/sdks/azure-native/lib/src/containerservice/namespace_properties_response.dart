// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_policies_response.dart';
import 'resource_quota_response.dart';

/// Properties of a namespace managed by ARM
class const NamespacePropertiesResponse({
  /// Action if Kubernetes namespace with same name already exists.
  final pulumi.Input<String?>? adoptionPolicy,

  /// The annotations of managed namespace.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The default network policy enforced upon the namespace. Customers can have other Kubernetes network policy objects under the namespace. Network policies are additive; if a policy or policies apply to a given pod for a given direction, the connections allowed in that direction for the pod is the union of what all applicable policies allow.
  final pulumi.Input<NetworkPoliciesResponse?>? defaultNetworkPolicy,

  /// The default resource quota enforced upon the namespace. Customers can have other Kubernetes resource quota objects under the namespace. Resource quotas are additive; if multiple resource quotas are applied to a given namespace, then the effective limit will be one such that all quotas on the namespace can be satisfied.
  final pulumi.Input<ResourceQuotaResponse?>? defaultResourceQuota,

  /// Delete options of a namespace.
  final pulumi.Input<String?>? deletePolicy,

  /// The labels of managed namespace.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The special FQDN used by the Azure Portal to access the Managed Cluster. This FQDN is for use only by the Azure Portal and should not be used by other clients. The Azure Portal requires certain Cross-Origin Resource Sharing (CORS) headers to be sent in some responses, which Kubernetes APIServer doesn't handle by default. This special FQDN supports CORS, allowing the Azure Portal to function properly.
  required final pulumi.Input<String> portalFqdn,

  /// The current provisioning state of the namespace.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoptionPolicy': ?adoptionPolicy,
      'annotations': ?annotations,
      'defaultNetworkPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPoliciesResponse,
            Map<String, dynamic>
          >(defaultNetworkPolicy, (value) => value.toMap()),
      'defaultResourceQuota':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceQuotaResponse,
            Map<String, dynamic>
          >(defaultResourceQuota, (value) => value.toMap()),
      'deletePolicy': ?deletePolicy,
      'labels': ?labels,
      'portalFqdn': portalFqdn,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoptionPolicy: pulumi.decodeOptionalInput(
        map['adoptionPolicy'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultNetworkPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultNetworkPolicy'],
        NetworkPoliciesResponse.fromMap,
      ),
      defaultResourceQuota: pulumi.decodeOptionalObjectInput(
        map['defaultResourceQuota'],
        ResourceQuotaResponse.fromMap,
      ),
      deletePolicy: pulumi.decodeOptionalInput(
        map['deletePolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      portalFqdn: pulumi.decodeInput(map['portalFqdn'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
