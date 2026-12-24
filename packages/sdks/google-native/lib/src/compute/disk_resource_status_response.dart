// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_resource_status_async_replication_status_response.dart';

class const DiskResourceStatusResponse({
  required final pulumi.Input<DiskResourceStatusAsyncReplicationStatusResponse>
  asyncPrimaryDisk,

  /// Key: disk, value: AsyncReplicationStatus message
  required final pulumi.Input<Map<String, String>> asyncSecondaryDisks,

  /// Space used by data stored in the disk (in bytes). Note that this field is set only when the disk is in a storage pool.
  required final pulumi.Input<String> usedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncPrimaryDisk':
          pulumi.Input.mapInputValue<
            DiskResourceStatusAsyncReplicationStatusResponse,
            Map<String, dynamic>
          >(asyncPrimaryDisk, (value) => value.toMap()),
      'asyncSecondaryDisks': asyncSecondaryDisks,
      'usedBytes': usedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncPrimaryDisk: pulumi.decodeObjectInput(
        map['asyncPrimaryDisk'],
        DiskResourceStatusAsyncReplicationStatusResponse.fromMap,
      ),
      asyncSecondaryDisks: pulumi.decodeInput(
        map['asyncSecondaryDisks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usedBytes: pulumi.decodeInput(map['usedBytes'], pulumi.decodeString),
    );
  }
}
