// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_alpha_get_region_snapshot_args_doc}
/// Arguments for getRegionSnapshot.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_get_region_snapshot_args_doc}
class const GetRegionSnapshotArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> snapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': region,
      'snapshot': snapshot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      snapshot: pulumi.decodeInput(map['snapshot'], pulumi.decodeString),
    );
  }
}
