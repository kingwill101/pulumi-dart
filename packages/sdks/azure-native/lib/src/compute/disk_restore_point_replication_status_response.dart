// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

/// The instance view of a disk restore point.
class const DiskRestorePointReplicationStatusResponse({
  /// Replication completion percentage.
  final pulumi.Input<int?>? completionPercent,

  /// The resource status information.
  final pulumi.Input<InstanceViewStatusResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionPercent': ?completionPercent,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceViewStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionPercent: pulumi.decodeOptionalInput(
        map['completionPercent'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        InstanceViewStatusResponse.fromMap,
      ),
    );
  }
}
