// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';

/// Definition of Hardware
class const HardwareResponse({
  /// CPU count of the Instance.
  final pulumi.Input<int?>? cpuCount,

  /// Disks attached to the Instance.
  final pulumi.Input<List<DiskResponse>?>? disks,

  /// RAM Size of the Instance.
  final pulumi.Input<int?>? ramSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': ?cpuCount,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<DiskResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      ramSizeInGb: pulumi.decodeOptionalInput(
        map['ramSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
