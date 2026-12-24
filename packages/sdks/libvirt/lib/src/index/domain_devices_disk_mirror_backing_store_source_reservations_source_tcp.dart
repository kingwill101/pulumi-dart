// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_reservations_source_tcp_reconnect.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcp({
  /// Sets the host address for the TCP connection in the random number generator backend.
  final pulumi.Input<String?>? host,

  /// Specifies the operation mode for TCP in the random number generator backend.
  final pulumi.Input<String?>? mode,

  /// Configures reconnect settings for the UNIX domain socket in the backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcpReconnect?
  >?
  reconnect,

  /// Defines the service attribute for the TCP connection in the random number generator backend.
  final pulumi.Input<String?>? service,

  /// Enables or disables TLS encryption for the TCP connection in the backend.
  final pulumi.Input<String?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'mode': ?mode,
      'reconnect':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcpReconnect,
            Map<String, dynamic>
          >(reconnect, (value) => value.toMap()),
      'service': ?service,
      'tls': ?tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      reconnect: pulumi.decodeOptionalObjectInput(
        map['reconnect'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceTcpReconnect
            .fromMap,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeString),
    );
  }
}
