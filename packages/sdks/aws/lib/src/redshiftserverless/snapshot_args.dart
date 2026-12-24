// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshiftserverless_snapshot_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_redshiftserverless_snapshot_snapshot_args_doc}
class const SnapshotArgs({
  /// The namespace to create a snapshot for.
  required final pulumi.Input<String> namespaceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// How long to retain the created snapshot. Default value is `-1`.
  final pulumi.Input<int?>? retentionPeriod,

  /// The name of the snapshot.
  required final pulumi.Input<String> snapshotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'snapshotName': snapshotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      snapshotName: pulumi.decodeInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
    );
  }
}
