// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the SAP Enqueue Server properties.
class const EnqueueServerPropertiesResponse({
  /// Defines the health of SAP Instances.
  required final pulumi.Input<String> health,

  /// Enqueue Server SAP Hostname.
  required final pulumi.Input<String> hostname,

  /// Enqueue Server SAP IP Address.
  required final pulumi.Input<String> ipAddress,

  /// Enqueue Server Port.
  required final pulumi.Input<double> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'health': health,
      'hostname': hostname,
      'ipAddress': ipAddress,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
    );
  }
}
