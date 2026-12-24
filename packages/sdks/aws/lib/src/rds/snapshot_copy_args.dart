// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_snapshot_copy_snapshot_copy_args_doc}
/// The set of arguments for SnapshotCopy.
/// {@endtemplate}
/// {@macro pulumi_rds_snapshot_copy_snapshot_copy_args_doc}
class const SnapshotCopyArgs({
  /// Whether to copy existing tags. Defaults to `false`.
  final pulumi.Input<bool?>? copyTags,

  /// Destination Region to place snapshot copy.
  final pulumi.Input<String?>? destinationRegion,

  /// KMS key ID.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of an option group to associate with the copy of the snapshot.
  final pulumi.Input<String?>? optionGroupName,

  /// URL that contains a Signature Version 4 signed request.
  final pulumi.Input<String?>? presignedUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Snapshot identifier of the source snapshot.
  required final pulumi.Input<String> sourceDbSnapshotIdentifier,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// External custom Availability Zone.
  final pulumi.Input<String?>? targetCustomAvailabilityZone,

  /// Identifier for the snapshot.
  required final pulumi.Input<String> targetDbSnapshotIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyTags': ?copyTags,
      'destinationRegion': ?destinationRegion,
      'kmsKeyId': ?kmsKeyId,
      'optionGroupName': ?optionGroupName,
      'presignedUrl': ?presignedUrl,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'sourceDbSnapshotIdentifier': sourceDbSnapshotIdentifier,
      'tags': ?tags,
      'targetCustomAvailabilityZone': ?targetCustomAvailabilityZone,
      'targetDbSnapshotIdentifier': targetDbSnapshotIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      destinationRegion: pulumi.decodeOptionalInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      optionGroupName: pulumi.decodeOptionalInput(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      presignedUrl: pulumi.decodeOptionalInput(
        map['presignedUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedAccounts: pulumi.decodeOptionalInput(
        map['sharedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDbSnapshotIdentifier: pulumi.decodeInput(
        map['sourceDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetCustomAvailabilityZone: pulumi.decodeOptionalInput(
        map['targetCustomAvailabilityZone'],
        pulumi.decodeString,
      ),
      targetDbSnapshotIdentifier: pulumi.decodeInput(
        map['targetDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
