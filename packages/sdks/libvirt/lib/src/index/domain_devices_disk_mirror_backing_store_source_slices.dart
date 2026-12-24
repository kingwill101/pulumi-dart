// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_slices_slice.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceSlices({
  /// Specifies individual slice configurations within the mirror source.
  final pulumi.Input<
    List<DomainDevicesDiskMirrorBackingStoreSourceSlicesSlice>?
  >?
  slices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'slices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskMirrorBackingStoreSourceSlicesSlice>,
            List<Map<String, dynamic>>
          >(
            slices,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskMirrorBackingStoreSourceSlicesSlice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slices: pulumi.decodeOptionalInput(
        map['slices'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskMirrorBackingStoreSourceSlicesSlice.fromMap,
        ),
      ),
    );
  }
}
