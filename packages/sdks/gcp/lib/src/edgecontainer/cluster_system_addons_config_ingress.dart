// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterSystemAddonsConfigIngress({
  /// Whether Ingress is disabled.
  final pulumi.Input<bool?>? disabled,

  /// Ingress VIP.
  final pulumi.Input<String?>? ipv4Vip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': ?disabled, 'ipv4Vip': ?ipv4Vip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      ipv4Vip: pulumi.decodeOptionalInput(map['ipv4Vip'], pulumi.decodeString),
    );
  }
}
