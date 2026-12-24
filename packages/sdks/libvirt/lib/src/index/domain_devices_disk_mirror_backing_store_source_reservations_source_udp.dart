// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUdp({
  /// Sets the bind host address for the UDP connection in the random number generator backend.
  required final pulumi.Input<String> bindHost,

  /// Specifies the service attribute for binding in the UDP settings.
  required final pulumi.Input<String> bindService,

  /// Configures the host address used for the connection in the UDP settings.
  required final pulumi.Input<String> connectHost,

  /// Defines the service attribute for the connection in the UDP settings.
  required final pulumi.Input<String> connectService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindHost': bindHost,
      'bindService': bindService,
      'connectHost': connectHost,
      'connectService': connectService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindHost: pulumi.decodeInput(map['bindHost'], pulumi.decodeString),
      bindService: pulumi.decodeInput(map['bindService'], pulumi.decodeString),
      connectHost: pulumi.decodeInput(map['connectHost'], pulumi.decodeString),
      connectService: pulumi.decodeInput(
        map['connectService'],
        pulumi.decodeString,
      ),
    );
  }
}
