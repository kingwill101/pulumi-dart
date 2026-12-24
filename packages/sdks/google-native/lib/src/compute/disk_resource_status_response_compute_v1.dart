// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_resource_status_async_replication_status_response_compute_v1.dart';

class const DiskResourceStatusResponseComputeV1({
  required final pulumi.Input<
    DiskResourceStatusAsyncReplicationStatusResponseComputeV1
  >
  asyncPrimaryDisk,

  /// Key: disk, value: AsyncReplicationStatus message
  required final pulumi.Input<Map<String, String>> asyncSecondaryDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncPrimaryDisk':
          pulumi.Input.mapInputValue<
            DiskResourceStatusAsyncReplicationStatusResponseComputeV1,
            Map<String, dynamic>
          >(asyncPrimaryDisk, (value) => value.toMap()),
      'asyncSecondaryDisks': asyncSecondaryDisks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncPrimaryDisk: pulumi.decodeObjectInput(
        map['asyncPrimaryDisk'],
        DiskResourceStatusAsyncReplicationStatusResponseComputeV1.fromMap,
      ),
      asyncSecondaryDisks: pulumi.decodeInput(
        map['asyncSecondaryDisks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
