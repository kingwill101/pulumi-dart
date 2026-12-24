// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk.dart';

/// Definition of Hardware
class const Hardware({
  /// CPU count of the Instance.
  final pulumi.Input<int?>? cpuCount,

  /// Disks attached to the Instance.
  final pulumi.Input<List<Disk>?>? disks,

  /// RAM Size of the Instance.
  final pulumi.Input<int?>? ramSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': ?cpuCount,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<Disk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) => pulumi.Input.encodeList<Disk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'ramSizeInGb': ?ramSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, Disk.fromMap),
      ),
      ramSizeInGb: pulumi.decodeOptionalInput(
        map['ramSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
