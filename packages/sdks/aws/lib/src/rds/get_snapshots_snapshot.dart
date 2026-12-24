// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshots_snapshot_tag_list.dart';

class const GetSnapshotsSnapshot({
  /// Allocated storage size in gigabytes (GB).
  required final pulumi.Input<int> allocatedStorage,

  /// Name of the Availability Zone the DB instance was located in at the time of the DB snapshot.
  required final pulumi.Input<String> availabilityZone,

  /// Returns the list of snapshots created by the specific db_instance.
  required final pulumi.Input<String> dbInstanceIdentifier,

  /// ARN for the DB snapshot.
  required final pulumi.Input<String> dbSnapshotArn,

  /// Returns information on a specific snapshot_id.
  required final pulumi.Input<String> dbSnapshotIdentifier,

  /// Whether the DB snapshot is encrypted.
  required final pulumi.Input<bool> encrypted,

  /// Name of the database engine.
  required final pulumi.Input<String> engine,

  /// Version of the database engine.
  required final pulumi.Input<String> engineVersion,

  /// Provisioned IOPS (I/O operations per second) value of the DB instance at the time of the snapshot.
  required final pulumi.Input<int> iops,

  /// ARN for the KMS encryption key.
  required final pulumi.Input<String> kmsKeyId,

  /// License model information for the restored DB instance.
  required final pulumi.Input<String> licenseModel,

  /// Option group name for the DB snapshot.
  required final pulumi.Input<String> optionGroupName,

  /// Time when the snapshot was taken, in Universal Coordinated Time (UTC). Doesn't change when the snapshot is copied.
  required final pulumi.Input<String> originalSnapshotCreateTime,

  /// Port that the database engine was listening on at the time of the snapshot.
  required final pulumi.Input<int> port,

  /// Time when the snapshot was taken, in Universal Coordinated Time (UTC). Changes when the snapshot is copied.
  required final pulumi.Input<String> snapshotCreateTime,

  /// Type of snapshots to be returned. If you don't specify a SnapshotType value, then both automated and manual snapshots are returned. Shared and public DB snapshots are not included in the returned results by default. Possible values are `automated`, `manual`, `shared`, `public` and `awsbackup`.
  required final pulumi.Input<String> snapshotType,

  /// DB snapshot ARN that the DB snapshot was copied from. Only set for cross-account or cross-region copies.
  required final pulumi.Input<String> sourceDbSnapshotIdentifier,

  /// Region that the DB snapshot was created in or copied from.
  required final pulumi.Input<String> sourceRegion,

  /// Status of this DB snapshot.
  required final pulumi.Input<String> status,

  /// Storage type associated with the DB snapshot.
  required final pulumi.Input<String> storageType,

  /// List of tags attached to the DB snapshot. See `tagList` below.
  required final pulumi.Input<List<GetSnapshotsSnapshotTagList>> tagLists,

  /// ID of the VPC associated with the DB snapshot.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': allocatedStorage,
      'availabilityZone': availabilityZone,
      'dbInstanceIdentifier': dbInstanceIdentifier,
      'dbSnapshotArn': dbSnapshotArn,
      'dbSnapshotIdentifier': dbSnapshotIdentifier,
      'encrypted': encrypted,
      'engine': engine,
      'engineVersion': engineVersion,
      'iops': iops,
      'kmsKeyId': kmsKeyId,
      'licenseModel': licenseModel,
      'optionGroupName': optionGroupName,
      'originalSnapshotCreateTime': originalSnapshotCreateTime,
      'port': port,
      'snapshotCreateTime': snapshotCreateTime,
      'snapshotType': snapshotType,
      'sourceDbSnapshotIdentifier': sourceDbSnapshotIdentifier,
      'sourceRegion': sourceRegion,
      'status': status,
      'storageType': storageType,
      'tagLists':
          pulumi.Input.mapInputValue<
            List<GetSnapshotsSnapshotTagList>,
            List<Map<String, dynamic>>
          >(
            tagLists,
            (value) =>
                pulumi.Input.encodeList<
                  GetSnapshotsSnapshotTagList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbSnapshotArn: pulumi.decodeInput(
        map['dbSnapshotArn'],
        pulumi.decodeString,
      ),
      dbSnapshotIdentifier: pulumi.decodeInput(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeBool),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      licenseModel: pulumi.decodeInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      optionGroupName: pulumi.decodeInput(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      originalSnapshotCreateTime: pulumi.decodeInput(
        map['originalSnapshotCreateTime'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      snapshotCreateTime: pulumi.decodeInput(
        map['snapshotCreateTime'],
        pulumi.decodeString,
      ),
      snapshotType: pulumi.decodeInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDbSnapshotIdentifier: pulumi.decodeInput(
        map['sourceDbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      sourceRegion: pulumi.decodeInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
      tagLists: pulumi.decodeInput(
        map['tagLists'],
        (value) =>
            pulumi.decodeObjectList(value, GetSnapshotsSnapshotTagList.fromMap),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
