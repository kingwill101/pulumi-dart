// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_snapshot_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_rds_snapshot_snapshot_args_doc}
class const SnapshotArgs({
  /// DB instance identifier from which to take the snapshot.
  required final pulumi.Input<String> dbInstanceIdentifier,

  /// Identifier for the snapshot.
  required final pulumi.Input<String> dbSnapshotIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbInstanceIdentifier': dbInstanceIdentifier,
      'dbSnapshotIdentifier': dbSnapshotIdentifier,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbInstanceIdentifier: pulumi.decodeInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbSnapshotIdentifier: pulumi.decodeInput(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedAccounts: pulumi.decodeOptionalInput(
        map['sharedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
