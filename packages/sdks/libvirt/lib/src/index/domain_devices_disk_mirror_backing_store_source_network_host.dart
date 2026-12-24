// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkHost({
  /// Defines the name of the iSCSI host for the source configuration.
  final pulumi.Input<String?>? name,

  /// Specifies the port number for the iSCSI host connection.
  final pulumi.Input<String?>? port,

  /// Sets the socket configuration for the iSCSI host connection.
  final pulumi.Input<String?>? socket,

  /// Specifies the transport method used for the iSCSI host connection.
  final pulumi.Input<String?>? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'port': ?port,
      'socket': ?socket,
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      socket: pulumi.decodeOptionalInput(map['socket'], pulumi.decodeString),
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
