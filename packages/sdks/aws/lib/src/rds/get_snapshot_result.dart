// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// Allocated storage size in gigabytes (GB).
  final int? allocatedStorage,

  /// Name of the Availability Zone the DB instance was located in at the time of the DB snapshot.
  final String? availabilityZone,
  final String? dbInstanceIdentifier,

  /// ARN for the DB snapshot.
  final String? dbSnapshotArn,
  final String? dbSnapshotIdentifier,

  /// Whether the DB snapshot is encrypted.
  final bool? encrypted,

  /// Name of the database engine.
  final String? engine,

  /// Version of the database engine.
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includePublic,
  final bool? includeShared,

  /// Provisioned IOPS (I/O operations per second) value of the DB instance at the time of the snapshot.
  final int? iops,

  /// ARN for the KMS encryption key.
  final String? kmsKeyId,

  /// License model information for the restored DB instance.
  final String? licenseModel,
  final bool? mostRecent,

  /// Provides the option group name for the DB snapshot.
  final String? optionGroupName,

  /// Provides the time when the snapshot was taken, in Universal Coordinated Time (UTC). Doesn't change when the snapshot is copied.
  final String? originalSnapshotCreateTime,

  /// Port that the database engine was listening on at the time of the snapshot.
  final int? port,
  final String? region,

  /// Provides the time when the snapshot was taken, in Universal Coordinated Time (UTC). Changes for the copy when the snapshot is copied.
  final String? snapshotCreateTime,
  final String? snapshotType,

  /// DB snapshot ARN that the DB snapshot was copied from. It only has value in case of cross customer or cross region copy.
  final String? sourceDbSnapshotIdentifier,

  /// Region that the DB snapshot was created in or copied from.
  final String? sourceRegion,

  /// Status of this DB snapshot.
  final String? status,

  /// Storage type associated with DB snapshot.
  final String? storageType,
  final Map<String, String>? tags,

  /// ID of the VPC associated with the DB snapshot.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'availabilityZone': ?availabilityZone,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbSnapshotArn': ?dbSnapshotArn,
      'dbSnapshotIdentifier': ?dbSnapshotIdentifier,
      'encrypted': ?encrypted,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'includePublic': ?includePublic,
      'includeShared': ?includeShared,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'mostRecent': ?mostRecent,
      'optionGroupName': ?optionGroupName,
      'originalSnapshotCreateTime': ?originalSnapshotCreateTime,
      'port': ?port,
      'region': ?region,
      'snapshotCreateTime': ?snapshotCreateTime,
      'snapshotType': ?snapshotType,
      'sourceDbSnapshotIdentifier': ?sourceDbSnapshotIdentifier,
      'sourceRegion': ?sourceRegion,
      'status': ?status,
      'storageType': ?storageType,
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
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeOptional(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbSnapshotArn: pulumi.decodeOptional(
        map['dbSnapshotArn'],
        pulumi.decodeString,
      ),
      dbSnapshotIdentifier: pulumi.decodeOptional(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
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
      iops: pulumi.decodeOptional(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      optionGroupName: pulumi.decodeOptional(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      originalSnapshotCreateTime: pulumi.decodeOptional(
        map['originalSnapshotCreateTime'],
        pulumi.decodeString,
      ),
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
      sourceDbSnapshotIdentifier: pulumi.decodeOptional(
        map['sourceDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      sourceRegion: pulumi.decodeOptional(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
