// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_restore_point_instance_view_response.dart';
import 'instance_view_status_response.dart';

/// The instance view of a restore point.
class const RestorePointInstanceViewResponse({
  /// The disk restore points information.
  final pulumi.Input<List<DiskRestorePointInstanceViewResponse>?>?
  diskRestorePoints,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskRestorePoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskRestorePointInstanceViewResponse>,
            List<Map<String, dynamic>>
          >(
            diskRestorePoints,
            (value) =>
                pulumi.Input.encodeList<
                  DiskRestorePointInstanceViewResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskRestorePoints: pulumi.decodeOptionalInput(
        map['diskRestorePoints'],
        (value) => pulumi.decodeObjectList(
          value,
          DiskRestorePointInstanceViewResponse.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
    );
  }
}
