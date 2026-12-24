// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pubsub_v1_get_snapshot_args_doc}
/// Arguments for getSnapshot.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1_get_snapshot_args_doc}
class const GetSnapshotArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> snapshotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'snapshotId': snapshotId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
    );
  }
}
