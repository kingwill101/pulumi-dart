// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_reservations_source_file_sec_label.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFile({
  /// Specifies if data should be appended to the file used as a source.
  final pulumi.Input<String?>? append,

  /// Sets the file path for the RNG source in the EGD backend.
  required final pulumi.Input<String> path,

  /// Configures security label settings for the file source in the EGD backend.
  final pulumi.Input<
    List<
      DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFileSecLabel
    >?
  >?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'append': ?append,
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFileSecLabel
            >,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFileSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      append: pulumi.decodeOptionalInput(map['append'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFileSecLabel
              .fromMap,
        ),
      ),
    );
  }
}
