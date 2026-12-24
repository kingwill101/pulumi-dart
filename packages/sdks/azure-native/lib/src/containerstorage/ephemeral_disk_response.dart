// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';

/// Ephemeral Disk Pool Properties
class EphemeralDiskResponse {
  /// Only required if individual disk selection is desired. Path to disk, e.g. &lt;nodename&gt;:/dev/sda or WWN. Supports specifying multiple disks (same syntax as tags).
  final pulumi.Input<List<DiskResponse>?>? disks;

  /// The number of data copies. Default 3.
  final pulumi.Input<double?>? replicas;

  /// Creates a new [EphemeralDiskResponse].
  /// [disks] Only required if individual disk selection is desired. Path to disk, e.g. &lt;nodename&gt;:/dev/sda or WWN. Supports specifying multiple disks (same syntax as tags).
  /// [replicas] The number of data copies. Default 3.
  new({this.disks, pulumi.Input<double?>? replicas})
    : replicas = replicas ?? pulumi.Input.fromValue(3);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'replicas': ?replicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        pulumi.decodeNumber,
      ),
    );
  }
}
