// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClusterSnapshot.
class const GetClusterSnapshotResult({
  /// Allocated storage size in gigabytes (GB).
  final int? allocatedStorage,

  /// List of EC2 Availability Zones that instances in the DB cluster snapshot can be restored in.
  final List<String>? availabilityZones,
  final String? dbClusterIdentifier,

  /// ARN for the DB Cluster Snapshot.
  final String? dbClusterSnapshotArn,
  final String? dbClusterSnapshotIdentifier,

  /// Name of the database engine.
  final String? engine,

  /// Version of the database engine for this DB cluster snapshot.
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includePublic,
  final bool? includeShared,

  /// If storageEncrypted is true, the AWS KMS key identifier for the encrypted DB cluster snapshot.
  final String? kmsKeyId,

  /// License model information for the restored DB cluster.
  final String? licenseModel,
  final bool? mostRecent,

  /// Port that the DB cluster was listening on at the time of the snapshot.
  final int? port,
  final String? region,

  /// Time when the snapshot was taken, in Universal Coordinated Time (UTC).
  final String? snapshotCreateTime,
  final String? snapshotType,

  /// DB Cluster Snapshot ARN that the DB Cluster Snapshot was copied from. It only has value in case of cross customer or cross region copy.
  final String? sourceDbClusterSnapshotArn,

  /// Status of this DB Cluster Snapshot.
  final String? status,

  /// Whether the DB cluster snapshot is encrypted.
  final bool? storageEncrypted,
  final Map<String, String>? tags,

  /// VPC ID associated with the DB cluster snapshot.
  final String? vpcId,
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
      'id': ?id,
      'includePublic': ?includePublic,
      'includeShared': ?includeShared,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'mostRecent': ?mostRecent,
      'port': ?port,
      'region': ?region,
      'snapshotCreateTime': ?snapshotCreateTime,
      'snapshotType': ?snapshotType,
      'sourceDbClusterSnapshotArn': ?sourceDbClusterSnapshotArn,
      'status': ?status,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptional(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbClusterIdentifier: pulumi.decodeOptional(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotArn: pulumi.decodeOptional(
        map['dbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotIdentifier: pulumi.decodeOptional(
        map['dbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includePublic: pulumi.decodeOptional(
        map['includePublic'],
        pulumi.decodeBool,
      ),
      includeShared: pulumi.decodeOptional(
        map['includeShared'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      snapshotCreateTime: pulumi.decodeOptional(
        map['snapshotCreateTime'],
        pulumi.decodeString,
      ),
      snapshotType: pulumi.decodeOptional(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDbClusterSnapshotArn: pulumi.decodeOptional(
        map['sourceDbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptional(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
