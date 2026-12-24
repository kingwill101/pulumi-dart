// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Default network policy of the namespace, specifying ingress and egress rules.
class NetworkPoliciesResponse {
  /// Egress policy for the network.
  final pulumi.Input<String?>? egress;

  /// Ingress policy for the network.
  final pulumi.Input<String?>? ingress;

  /// Creates a new [NetworkPoliciesResponse].
  /// [egress] Egress policy for the network.
  /// [ingress] Ingress policy for the network.
  new({pulumi.Input<String?>? egress, pulumi.Input<String?>? ingress})
    : egress = egress ?? pulumi.Input.fromValue('AllowAll'),
      ingress = ingress ?? pulumi.Input.fromValue('AllowSameNamespace');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'egress': ?egress, 'ingress': ?ingress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egress: pulumi.decodeOptionalInput(map['egress'], pulumi.decodeString),
      ingress: pulumi.decodeOptionalInput(map['ingress'], pulumi.decodeString),
    );
  }
}
