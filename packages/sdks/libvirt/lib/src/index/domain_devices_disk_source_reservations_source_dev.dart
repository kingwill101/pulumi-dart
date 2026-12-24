// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_source_reservations_source_dev_sec_label.dart';

class const DomainDevicesDiskSourceReservationsSourceDev({
  /// Specifies the path to the device file for the EGD backend.
  required final pulumi.Input<String> path,

  /// Configures the security label settings for the device source in the EGD backend.
  final pulumi.Input<
    List<DomainDevicesDiskSourceReservationsSourceDevSecLabel>?
  >?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskSourceReservationsSourceDevSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskSourceReservationsSourceDevSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskSourceReservationsSourceDevSecLabel.fromMap,
        ),
      ),
    );
  }
}
