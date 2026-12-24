// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer end point to store and retrieve data during a contact with the spacecraft.
class const EndPointResponse({
  /// Name of an end point.
  required final pulumi.Input<String> endPointName,

  /// IP Address (IPv4).
  required final pulumi.Input<String> ipAddress,

  /// TCP port to listen on to receive data.
  required final pulumi.Input<String> port,

  /// Protocol either UDP or TCP.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endPointName': endPointName,
      'ipAddress': ipAddress,
      'port': port,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endPointName: pulumi.decodeInput(
        map['endPointName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
