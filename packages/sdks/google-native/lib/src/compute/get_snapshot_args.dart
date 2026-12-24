// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_alpha_get_snapshot_args_doc}
/// Arguments for getSnapshot.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_get_snapshot_args_doc}
class const GetSnapshotArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> snapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'snapshot': snapshot};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      snapshot: pulumi.decodeInput(map['snapshot'], pulumi.decodeString),
    );
  }
}
