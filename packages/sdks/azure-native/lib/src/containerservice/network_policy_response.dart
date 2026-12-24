// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The network policy for the managed namespace.
class const NetworkPolicyResponse({
  /// The egress policy for the managed namespace.
  final pulumi.Input<String?>? egress,

  /// The ingress policy for the managed namespace.
  final pulumi.Input<String?>? ingress,
}) {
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
