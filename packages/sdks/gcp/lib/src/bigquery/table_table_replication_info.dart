// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableTableReplicationInfo({
  /// The interval at which the source
  /// materialized view is polled for updates. The default is 300000.
  final pulumi.Input<int?>? replicationIntervalMs,

  /// The ID of the source dataset.
  required final pulumi.Input<String> sourceDatasetId,

  /// The ID of the source project.
  required final pulumi.Input<String> sourceProjectId,

  /// The ID of the source materialized view.
  required final pulumi.Input<String> sourceTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicationIntervalMs': ?replicationIntervalMs,
      'sourceDatasetId': sourceDatasetId,
      'sourceProjectId': sourceProjectId,
      'sourceTableId': sourceTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicationIntervalMs: pulumi.decodeOptionalInput(
        map['replicationIntervalMs'],
        pulumi.decodeInt,
      ),
      sourceDatasetId: pulumi.decodeInput(
        map['sourceDatasetId'],
        pulumi.decodeString,
      ),
      sourceProjectId: pulumi.decodeInput(
        map['sourceProjectId'],
        pulumi.decodeString,
      ),
      sourceTableId: pulumi.decodeInput(
        map['sourceTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
