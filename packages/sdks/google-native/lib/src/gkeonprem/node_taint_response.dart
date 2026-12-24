// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeTaint applied to every Kubernetes node in a node pool. Kubernetes taints can be used together with tolerations to control how workloads are scheduled to your nodes. Node taints are permanent.
class const NodeTaintResponse({
  /// The taint effect.
  required final pulumi.Input<String> effect,

  /// Key associated with the effect.
  required final pulumi.Input<String> key,

  /// Value associated with the effect.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effect': effect, 'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
