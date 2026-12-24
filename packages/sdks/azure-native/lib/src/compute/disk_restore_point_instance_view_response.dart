// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_restore_point_replication_status_response.dart';

/// The instance view of a disk restore point.
class const DiskRestorePointInstanceViewResponse({
  /// Disk restore point Id.
  final pulumi.Input<String?>? id,

  /// The disk restore point replication status information.
  final pulumi.Input<DiskRestorePointReplicationStatusResponse?>?
  replicationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'replicationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DiskRestorePointReplicationStatusResponse,
            Map<String, dynamic>
          >(replicationStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      replicationStatus: pulumi.decodeOptionalObjectInput(
        map['replicationStatus'],
        DiskRestorePointReplicationStatusResponse.fromMap,
      ),
    );
  }
}
