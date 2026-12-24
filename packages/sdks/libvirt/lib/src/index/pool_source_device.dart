// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_device_free_extent.dart';

class const PoolSourceDevice({
  /// Controls the free extents available for allocation within the source device.
  final pulumi.Input<List<PoolSourceDeviceFreeExtent>?>? freeExtents,

  /// Configures the separator character used for partitioning in the device path.
  final pulumi.Input<String?>? partSeparator,

  /// Specifies the physical path to the device used as the source for the storage pool.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'freeExtents':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolSourceDeviceFreeExtent>,
            List<Map<String, dynamic>>
          >(
            freeExtents,
            (value) =>
                pulumi.Input.encodeList<
                  PoolSourceDeviceFreeExtent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partSeparator': ?partSeparator,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      freeExtents: pulumi.decodeOptionalInput(
        map['freeExtents'],
        (value) =>
            pulumi.decodeObjectList(value, PoolSourceDeviceFreeExtent.fromMap),
      ),
      partSeparator: pulumi.decodeOptionalInput(
        map['partSeparator'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
