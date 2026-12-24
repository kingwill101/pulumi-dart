// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the SAP Gateway Server properties.
class const GatewayServerPropertiesResponse({
  /// Defines the health of SAP Instances.
  required final pulumi.Input<String> health,

  /// Gateway Port.
  required final pulumi.Input<double> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'health': health, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
    );
  }
}
