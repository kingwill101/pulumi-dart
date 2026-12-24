// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_snapshot_copy_timeouts.dart';

/// Input properties used for looking up and filtering ClusterSnapshotCopy resources.
class const ClusterSnapshotCopyState({
  /// Allocated storage size in gigabytes (GB).
  final pulumi.Input<int?>? allocatedStorage,

  /// Whether to copy existing tags. Defaults to `false`.
  final pulumi.Input<bool?>? copyTags,

  /// ARN for the DB cluster snapshot.
  final pulumi.Input<String?>? dbClusterSnapshotArn,

  /// Destination region to place the snapshot copy.
  final pulumi.Input<String?>? destinationRegion,

  /// Name of the database engine.
  final pulumi.Input<String?>? engine,

  /// Version of the database engine.
  final pulumi.Input<String?>? engineVersion,

  /// KMS key ID.
  final pulumi.Input<String?>? kmsKeyId,

  /// License model information for the restored DB instance.
  final pulumi.Input<String?>? licenseModel,

  /// URL that contains a Signature Version 4 signed request.
  final pulumi.Input<String?>? presignedUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Type of the DB cluster snapshot.
  final pulumi.Input<String?>? snapshotType,

  /// Identifier of the source snapshot.
  final pulumi.Input<String?>? sourceDbClusterSnapshotIdentifier,

  /// Whether the DB cluster snapshot is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Storage type associated with DB cluster snapshot.
  final pulumi.Input<String?>? storageType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Identifier for the snapshot.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? targetDbClusterSnapshotIdentifier,
  final pulumi.Input<ClusterSnapshotCopyTimeouts?>? timeouts,

  /// Provides the VPC ID associated with the DB cluster snapshot.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'copyTags': ?copyTags,
      'dbClusterSnapshotArn': ?dbClusterSnapshotArn,
      'destinationRegion': ?destinationRegion,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'presignedUrl': ?presignedUrl,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'snapshotType': ?snapshotType,
      'sourceDbClusterSnapshotIdentifier': ?sourceDbClusterSnapshotIdentifier,
      'storageEncrypted': ?storageEncrypted,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetDbClusterSnapshotIdentifier': ?targetDbClusterSnapshotIdentifier,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSnapshotCopyTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      dbClusterSnapshotArn: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      destinationRegion: pulumi.decodeOptionalInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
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
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDbClusterSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['sourceDbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDbClusterSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['targetDbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterSnapshotCopyTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
