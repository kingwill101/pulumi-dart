// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'processor_feature_response.dart';
import 'tag_response.dart';

/// Definition of awsRdsDBSnapshot
class const AwsRdsDBSnapshotPropertiesResponse({
  /// &lt;p&gt;Specifies the allocated storage size in gibibytes (GiB).&lt;/p&gt;
  final pulumi.Input<int?>? allocatedStorage,

  /// &lt;p&gt;Specifies the name of the Availability Zone the DB instance was located in at the time of the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? availabilityZone,

  /// &lt;p&gt;Specifies the DB instance identifier of the DB instance this DB snapshot was created from.&lt;/p&gt;
  final pulumi.Input<String?>? dbInstanceIdentifier,

  /// &lt;p&gt;The Amazon Resource Name (ARN) for the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? dbSnapshotArn,

  /// &lt;p&gt;Specifies the identifier for the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? dbSnapshotIdentifier,

  /// &lt;p&gt;The Oracle system identifier (SID), which is the name of the Oracle database instance that manages your database files. The Oracle SID is also the name of your CDB.&lt;/p&gt;
  final pulumi.Input<String?>? dbSystemId,

  /// &lt;p&gt;The identifier for the source DB instance, which can't be changed and which is unique to an Amazon Web Services Region.&lt;/p&gt;
  final pulumi.Input<String?>? dbiResourceId,

  /// &lt;p&gt;Indicates whether the DB instance has a dedicated log volume (DLV) enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? dedicatedLogVolume,

  /// &lt;p&gt;Indicates whether the DB snapshot is encrypted.&lt;/p&gt;
  final pulumi.Input<bool?>? encrypted,

  /// &lt;p&gt;Specifies the name of the database engine.&lt;/p&gt;
  final pulumi.Input<String?>? engine,

  /// &lt;p&gt;Specifies the version of the database engine.&lt;/p&gt;
  final pulumi.Input<String?>? engineVersion,

  /// &lt;p&gt;Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) accounts to database accounts is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? iamDatabaseAuthenticationEnabled,

  /// &lt;p&gt;Specifies the time in Coordinated Universal Time (UTC) when the DB instance, from which the snapshot was taken, was created.&lt;/p&gt;
  final pulumi.Input<String?>? instanceCreateTime,

  /// &lt;p&gt;Specifies the Provisioned IOPS (I/O operations per second) value of the DB instance at the time of the snapshot.&lt;/p&gt;
  final pulumi.Input<int?>? iops,

  /// &lt;p&gt;If &lt;code&gt;Encrypted&lt;/code&gt; is true, the Amazon Web Services KMS key identifier for the encrypted DB snapshot.&lt;/p&gt; &lt;p&gt;The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key.&lt;/p&gt;
  final pulumi.Input<String?>? kmsKeyId,

  /// &lt;p&gt;License model information for the restored DB instance.&lt;/p&gt;
  final pulumi.Input<String?>? licenseModel,

  /// &lt;p&gt;Provides the master username for the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? masterUsername,

  /// &lt;p&gt;Indicates whether the snapshot is of a DB instance using the multi-tenant configuration (TRUE) or the single-tenant configuration (FALSE).&lt;/p&gt;
  final pulumi.Input<bool?>? multiTenant,

  /// &lt;p&gt;Provides the option group name for the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? optionGroupName,

  /// &lt;p&gt;Specifies the time of the CreateDBSnapshot operation in Coordinated Universal Time (UTC). Doesn't change when the snapshot is copied.&lt;/p&gt;
  final pulumi.Input<String?>? originalSnapshotCreateTime,

  /// &lt;p&gt;The percentage of the estimated data that has been transferred.&lt;/p&gt;
  final pulumi.Input<int?>? percentProgress,

  /// &lt;p&gt;Specifies the port that the database engine was listening on at the time of the snapshot.&lt;/p&gt;
  final pulumi.Input<int?>? port,

  /// &lt;p&gt;The number of CPU cores and the number of threads per core for the DB instance class of the DB instance when the DB snapshot was created.&lt;/p&gt;
  final pulumi.Input<List<ProcessorFeatureResponse>?>? processorFeatures,

  /// &lt;p&gt;Specifies when the snapshot was taken in Coordinated Universal Time (UTC). Changes for the copy when the snapshot is copied.&lt;/p&gt;
  final pulumi.Input<String?>? snapshotCreateTime,

  /// &lt;p&gt;The timestamp of the most recent transaction applied to the database that you're backing up. Thus, if you restore a snapshot, SnapshotDatabaseTime is the most recent transaction in the restored DB instance. In contrast, originalSnapshotCreateTime specifies the system time that the snapshot completed.&lt;/p&gt; &lt;p&gt;If you back up a read replica, you can determine the replica lag by comparing SnapshotDatabaseTime with originalSnapshotCreateTime. For example, if originalSnapshotCreateTime is two hours later than SnapshotDatabaseTime, then the replica lag is two hours.&lt;/p&gt;
  final pulumi.Input<String?>? snapshotDatabaseTime,

  /// &lt;p&gt;Specifies where manual snapshots are stored: Amazon Web Services Outposts or the Amazon Web Services Region.&lt;/p&gt;
  final pulumi.Input<String?>? snapshotTarget,

  /// &lt;p&gt;Provides the type of the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? snapshotType,

  /// &lt;p&gt;The DB snapshot Amazon Resource Name (ARN) that the DB snapshot was copied from. It only has a value in the case of a cross-account or cross-Region copy.&lt;/p&gt;
  final pulumi.Input<String?>? sourceDBSnapshotIdentifier,

  /// &lt;p&gt;The Amazon Web Services Region that the DB snapshot was created in or copied from.&lt;/p&gt;
  final pulumi.Input<String?>? sourceRegion,

  /// &lt;p&gt;Specifies the status of this DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? status,

  /// &lt;p&gt;Specifies the storage throughput for the DB snapshot.&lt;/p&gt;
  final pulumi.Input<int?>? storageThroughput,

  /// &lt;p&gt;Specifies the storage type associated with DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? storageType,

  /// Property tagList
  final pulumi.Input<List<TagResponse>?>? tagList,

  /// &lt;p&gt;The ARN from the key store with which to associate the instance for TDE encryption.&lt;/p&gt;
  final pulumi.Input<String?>? tdeCredentialArn,

  /// &lt;p&gt;The time zone of the DB snapshot. In most cases, the &lt;code&gt;Timezone&lt;/code&gt; element is empty. &lt;code&gt;Timezone&lt;/code&gt; content appears only for snapshots taken from Microsoft SQL Server DB instances that were created with a time zone specified.&lt;/p&gt;
  final pulumi.Input<String?>? timezone,

  /// &lt;p&gt;Provides the VPC ID associated with the DB snapshot.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'availabilityZone': ?availabilityZone,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbSnapshotArn': ?dbSnapshotArn,
      'dbSnapshotIdentifier': ?dbSnapshotIdentifier,
      'dbSystemId': ?dbSystemId,
      'dbiResourceId': ?dbiResourceId,
      'dedicatedLogVolume': ?dedicatedLogVolume,
      'encrypted': ?encrypted,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'iamDatabaseAuthenticationEnabled': ?iamDatabaseAuthenticationEnabled,
      'instanceCreateTime': ?instanceCreateTime,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'licenseModel': ?licenseModel,
      'masterUsername': ?masterUsername,
      'multiTenant': ?multiTenant,
      'optionGroupName': ?optionGroupName,
      'originalSnapshotCreateTime': ?originalSnapshotCreateTime,
      'percentProgress': ?percentProgress,
      'port': ?port,
      'processorFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProcessorFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            processorFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  ProcessorFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'snapshotCreateTime': ?snapshotCreateTime,
      'snapshotDatabaseTime': ?snapshotDatabaseTime,
      'snapshotTarget': ?snapshotTarget,
      'snapshotType': ?snapshotType,
      'sourceDBSnapshotIdentifier': ?sourceDBSnapshotIdentifier,
      'sourceRegion': ?sourceRegion,
      'status': ?status,
      'storageThroughput': ?storageThroughput,
      'storageType': ?storageType,
      'tagList':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tagList,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tdeCredentialArn': ?tdeCredentialArn,
      'timezone': ?timezone,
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
      dbInstanceIdentifier: pulumi.decodeOptionalInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbSnapshotArn: pulumi.decodeOptionalInput(
        map['dbSnapshotArn'],
        pulumi.decodeString,
      ),
      dbSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      dbSystemId: pulumi.decodeOptionalInput(
        map['dbSystemId'],
        pulumi.decodeString,
      ),
      dbiResourceId: pulumi.decodeOptionalInput(
        map['dbiResourceId'],
        pulumi.decodeString,
      ),
      dedicatedLogVolume: pulumi.decodeOptionalInput(
        map['dedicatedLogVolume'],
        pulumi.decodeBool,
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
      iamDatabaseAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['iamDatabaseAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      instanceCreateTime: pulumi.decodeOptionalInput(
        map['instanceCreateTime'],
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
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      multiTenant: pulumi.decodeOptionalInput(
        map['multiTenant'],
        pulumi.decodeBool,
      ),
      optionGroupName: pulumi.decodeOptionalInput(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      originalSnapshotCreateTime: pulumi.decodeOptionalInput(
        map['originalSnapshotCreateTime'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      processorFeatures: pulumi.decodeOptionalInput(
        map['processorFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, ProcessorFeatureResponse.fromMap),
      ),
      snapshotCreateTime: pulumi.decodeOptionalInput(
        map['snapshotCreateTime'],
        pulumi.decodeString,
      ),
      snapshotDatabaseTime: pulumi.decodeOptionalInput(
        map['snapshotDatabaseTime'],
        pulumi.decodeString,
      ),
      snapshotTarget: pulumi.decodeOptionalInput(
        map['snapshotTarget'],
        pulumi.decodeString,
      ),
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDBSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['sourceDBSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      sourceRegion: pulumi.decodeOptionalInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageThroughput: pulumi.decodeOptionalInput(
        map['storageThroughput'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      tagList: pulumi.decodeOptionalInput(
        map['tagList'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      tdeCredentialArn: pulumi.decodeOptionalInput(
        map['tdeCredentialArn'],
        pulumi.decodeString,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
