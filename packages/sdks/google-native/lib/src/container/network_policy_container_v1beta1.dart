// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_policy_provider_container_v1beta1.dart';

/// Configuration options for the NetworkPolicy feature. https://kubernetes.io/docs/concepts/services-networking/networkpolicies/
class const NetworkPolicyContainerV1beta1({
  /// Whether network policy is enabled on the cluster.
  final pulumi.Input<bool?>? enabled,

  /// The selected network policy provider.
  final pulumi.Input<NetworkPolicyProviderContainerV1beta1?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'provider':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicyProviderContainerV1beta1,
            String
          >(provider, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      provider: pulumi.decodeEnumOptionalInput(
        map['provider'],
        NetworkPolicyProviderContainerV1beta1.fromValue,
      ),
    );
  }
}
