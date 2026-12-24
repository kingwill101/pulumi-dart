// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_resource_status_async_replication_status_response_compute_beta.dart';

class const DiskResourceStatusResponseComputeBeta({
  required final pulumi.Input<
    DiskResourceStatusAsyncReplicationStatusResponseComputeBeta
  >
  asyncPrimaryDisk,

  /// Key: disk, value: AsyncReplicationStatus message
  required final pulumi.Input<Map<String, String>> asyncSecondaryDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncPrimaryDisk':
          pulumi.Input.mapInputValue<
            DiskResourceStatusAsyncReplicationStatusResponseComputeBeta,
            Map<String, dynamic>
          >(asyncPrimaryDisk, (value) => value.toMap()),
      'asyncSecondaryDisks': asyncSecondaryDisks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncPrimaryDisk: pulumi.decodeObjectInput(
        map['asyncPrimaryDisk'],
        DiskResourceStatusAsyncReplicationStatusResponseComputeBeta.fromMap,
      ),
      asyncSecondaryDisks: pulumi.decodeInput(
        map['asyncSecondaryDisks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
