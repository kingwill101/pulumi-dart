// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SnapshotCopy resources.
class const SnapshotCopyState({
  /// Allocated storage size in gigabytes (GB).
  final pulumi.Input<int?>? allocatedStorage,

  /// Name of the Availability Zone the DB instance was located in at the time of the DB snapshot.
  final pulumi.Input<String?>? availabilityZone,

  /// Whether to copy existing tags. Defaults to `false`.
  final pulumi.Input<bool?>? copyTags,

  /// ARN for the DB snapshot.
  final pulumi.Input<String?>? dbSnapshotArn,

  /// Destination Region to place snapshot copy.
  final pulumi.Input<String?>? destinationRegion,

  /// Whether the DB snapshot is encrypted.
  final pulumi.Input<bool?>? encrypted,

  /// Name of the database engine.
  final pulumi.Input<String?>? engine,

  /// Version of the database engine.
  final pulumi.Input<String?>? engineVersion,

  /// Provisioned IOPS (I/O operations per second) value of the DB instance at the time of the snapshot.
  final pulumi.Input<int?>? iops,

  /// KMS key ID.
  final pulumi.Input<String?>? kmsKeyId,

  /// License model information for the restored DB instance.
  final pulumi.Input<String?>? licenseModel,

  /// Name of an option group to associate with the copy of the snapshot.
  final pulumi.Input<String?>? optionGroupName,

  /// Port that the database engine is listening on.
  final pulumi.Input<int?>? port,

  /// URL that contains a Signature Version 4 signed request.
  final pulumi.Input<String?>? presignedUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Type of the DB snapshot.
  final pulumi.Input<String?>? snapshotType,

  /// Snapshot identifier of the source snapshot.
  final pulumi.Input<String?>? sourceDbSnapshotIdentifier,

  /// Region that the DB snapshot was created in or copied from.
  final pulumi.Input<String?>? sourceRegion,

  /// Storage type associated with DB snapshot.
  final pulumi.Input<String?>? storageType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// External custom Availability Zone.
  final pulumi.Input<String?>? targetCustomAvailabilityZone,

  /// Identifier for the snapshot.
  final pulumi.Input<String?>? targetDbSnapshotIdentifier,

  /// Provides the VPC ID associated with the DB snapshot.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'availabilityZone': ?availabilityZone,
      'copyTags': ?copyTags,
      'dbSnapshotArn': ?dbSnapshotArn,
      'destinationRegion': ?destinationRegion,
      'encrypted': ?encrypted,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'optionGroupName': ?optionGroupName,
      'port': ?port,
      'presignedUrl': ?presignedUrl,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'snapshotType': ?snapshotType,
      'sourceDbSnapshotIdentifier': ?sourceDbSnapshotIdentifier,
      'sourceRegion': ?sourceRegion,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetCustomAvailabilityZone': ?targetCustomAvailabilityZone,
      'targetDbSnapshotIdentifier': ?targetDbSnapshotIdentifier,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      dbSnapshotArn: pulumi.decodeOptionalInput(
        map['dbSnapshotArn'],
        pulumi.decodeString,
      ),
      destinationRegion: pulumi.decodeOptionalInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      optionGroupName: pulumi.decodeOptionalInput(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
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
      sourceDbSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['sourceDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      sourceRegion: pulumi.decodeOptionalInput(
        map['sourceRegion'],
        pulumi.decodeString,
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
      targetCustomAvailabilityZone: pulumi.decodeOptionalInput(
        map['targetCustomAvailabilityZone'],
        pulumi.decodeString,
      ),
      targetDbSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['targetDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
