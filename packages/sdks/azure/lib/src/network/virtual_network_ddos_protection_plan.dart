// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkDdosProtectionPlan({
  /// Enable/disable DDoS Protection Plan on Virtual Network.
  required final pulumi.Input<bool> enable,

  /// The ID of DDoS Protection Plan.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
