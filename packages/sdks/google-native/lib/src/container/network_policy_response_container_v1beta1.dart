// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for the NetworkPolicy feature. https://kubernetes.io/docs/concepts/services-networking/networkpolicies/
class const NetworkPolicyResponseContainerV1beta1({
  /// Whether network policy is enabled on the cluster.
  required final pulumi.Input<bool> enabled,

  /// The selected network policy provider.
  required final pulumi.Input<String> provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'provider': provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
    );
  }
}
