// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_source_reservations_source_unix_reconnect.dart';
import 'domain_devices_disk_mirror_source_reservations_source_unix_sec_label.dart';

class const DomainDevicesDiskMirrorSourceReservationsSourceUnix({
  /// Sets the mode attribute for the UNIX domain socket in the random number generator backend.
  final pulumi.Input<String?>? mode,

  /// Specifies the path to the UNIX domain socket for connection.
  final pulumi.Input<String?>? path,

  /// Configures reconnect settings for the UNIX domain socket in the backend.
  final pulumi.Input<
    DomainDevicesDiskMirrorSourceReservationsSourceUnixReconnect?
  >?
  reconnect,

  /// Configures the security label for the UNIX domain socket.
  final pulumi.Input<
    List<DomainDevicesDiskMirrorSourceReservationsSourceUnixSecLabel>?
  >?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'path': ?path,
      'reconnect':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceUnixReconnect,
            Map<String, dynamic>
          >(reconnect, (value) => value.toMap()),
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskMirrorSourceReservationsSourceUnixSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskMirrorSourceReservationsSourceUnixSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      reconnect: pulumi.decodeOptionalObjectInput(
        map['reconnect'],
        DomainDevicesDiskMirrorSourceReservationsSourceUnixReconnect.fromMap,
      ),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskMirrorSourceReservationsSourceUnixSecLabel.fromMap,
        ),
      ),
    );
  }
}
