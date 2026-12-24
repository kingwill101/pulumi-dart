// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for NetworkPolicy. This only tracks whether the addon is enabled or not on the Master, it does not track whether network policy is enabled for the nodes.
class const NetworkPolicyConfigResponseContainerV1beta1({
  /// Whether NetworkPolicy is enabled for this cluster.
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
