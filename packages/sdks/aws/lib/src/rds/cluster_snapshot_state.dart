// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterSnapshot resources.
class const ClusterSnapshotState({
  /// Allocated storage size in gigabytes (GB).
  final pulumi.Input<int?>? allocatedStorage,

  /// List of EC2 Availability Zones that instances in the DB cluster snapshot can be restored in.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// DB Cluster Identifier from which to take the snapshot.
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// ARN for the DB Cluster Snapshot.
  final pulumi.Input<String?>? dbClusterSnapshotArn,

  /// Identifier for the snapshot.
  final pulumi.Input<String?>? dbClusterSnapshotIdentifier,

  /// Name of the database engine.
  final pulumi.Input<String?>? engine,

  /// Version of the database engine for this DB cluster snapshot.
  final pulumi.Input<String?>? engineVersion,

  /// If storageEncrypted is true, the AWS KMS key identifier for the encrypted DB cluster snapshot.
  final pulumi.Input<String?>? kmsKeyId,

  /// License model information for the restored DB cluster.
  final pulumi.Input<String?>? licenseModel,

  /// Port that the DB cluster was listening on at the time of the snapshot.
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Account IDs to share the snapshot with. Use `all` to make the snapshot public.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Type of the DB cluster snapshot.
  final pulumi.Input<String?>? snapshotType,

  /// DB Cluster Snapshot ARN that the DB Cluster Snapshot was copied from. It only has value in case of cross customer or cross region copy.
  final pulumi.Input<String?>? sourceDbClusterSnapshotArn,

  /// Status of this DB Cluster Snapshot.
  final pulumi.Input<String?>? status,

  /// Whether the DB cluster snapshot is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Map of tags to assign to the DB cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC ID associated with the DB cluster snapshot.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'availabilityZones': ?availabilityZones,
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbClusterSnapshotArn': ?dbClusterSnapshotArn,
      'dbClusterSnapshotIdentifier': ?dbClusterSnapshotIdentifier,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'port': ?port,
      'region': ?region,
      'sharedAccounts': ?sharedAccounts,
      'snapshotType': ?snapshotType,
      'sourceDbClusterSnapshotArn': ?sourceDbClusterSnapshotArn,
      'status': ?status,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotArn: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotIdentifier'],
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
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedAccounts: pulumi.decodeOptionalInput(
        map['sharedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDbClusterSnapshotArn: pulumi.decodeOptionalInput(
        map['sourceDbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
