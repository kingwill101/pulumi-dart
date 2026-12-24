// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the SAP message server properties.
class const MessageServerPropertiesResponse({
  /// Defines the health of SAP Instances.
  required final pulumi.Input<String> health,

  /// message server SAP Hostname.
  required final pulumi.Input<String> hostname,

  /// message server HTTP Port.
  required final pulumi.Input<double> httpPort,

  /// message server HTTPS Port.
  required final pulumi.Input<double> httpsPort,

  /// message server internal MS port.
  required final pulumi.Input<double> internalMsPort,

  /// message server IP Address.
  required final pulumi.Input<String> ipAddress,

  /// message server port.
  required final pulumi.Input<double> msPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'health': health,
      'hostname': hostname,
      'httpPort': httpPort,
      'httpsPort': httpsPort,
      'internalMsPort': internalMsPort,
      'ipAddress': ipAddress,
      'msPort': msPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeNumber),
      httpsPort: pulumi.decodeInput(map['httpsPort'], pulumi.decodeNumber),
      internalMsPort: pulumi.decodeInput(
        map['internalMsPort'],
        pulumi.decodeNumber,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      msPort: pulumi.decodeInput(map['msPort'], pulumi.decodeNumber),
    );
  }
}
