// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceUnixReconnect({
  /// Enables or disables the automatic reconnection feature for the UNIX domain socket.
  required final pulumi.Input<String> enabled,

  /// Sets the timeout duration for reconnections in the UNIX socket settings.
  final pulumi.Input<double?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeNumber),
    );
  }
}
