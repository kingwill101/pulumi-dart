// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_replication_configuration_rule_destination_access_control_translation.dart';
import 'bucket_v2_replication_configuration_rule_destination_metric.dart';
import 'bucket_v2_replication_configuration_rule_destination_replication_time.dart';

class const BucketV2ReplicationConfigurationRuleDestination({
  /// Overrides to use for object owners on replication. See `accessControlTranslation` Block below for details. Must be used in conjunction with `accountId` owner override configuration.
  final pulumi.Input<
    List<
      BucketV2ReplicationConfigurationRuleDestinationAccessControlTranslation
    >?
  >?
  accessControlTranslations,

  /// Account ID to use for overriding the object owner on replication. Must be used in conjunction with `accessControlTranslation` override configuration.
  final pulumi.Input<String?>? accountId,

  /// ARN of the S3 bucket where you want Amazon S3 to store replicas of the object identified by the rule.
  required final pulumi.Input<String> bucket,

  /// Enables replication metrics (required for S3 RTC). See `metrics` Block below for details.
  final pulumi.Input<
    List<BucketV2ReplicationConfigurationRuleDestinationMetric>?
  >?
  metrics,

  /// Destination KMS encryption key ARN for SSE-KMS replication. Must be used in conjunction with `sseKmsEncryptedObjects` source selection criteria.
  final pulumi.Input<String?>? replicaKmsKeyId,

  /// Enables S3 Replication Time Control (S3 RTC). See `replicationTime` Block below for details.
  final pulumi.Input<
    List<BucketV2ReplicationConfigurationRuleDestinationReplicationTime>?
  >?
  replicationTimes,

  /// [Storage class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_Destination.html#AmazonS3-Type-Destination-StorageClass) used to store the object. By default, Amazon S3 uses the storage class of the source object to create the object replica.
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlTranslations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              BucketV2ReplicationConfigurationRuleDestinationAccessControlTranslation
            >,
            List<Map<String, dynamic>>
          >(
            accessControlTranslations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ReplicationConfigurationRuleDestinationAccessControlTranslation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accountId': ?accountId,
      'bucket': bucket,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2ReplicationConfigurationRuleDestinationMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ReplicationConfigurationRuleDestinationMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaKmsKeyId': ?replicaKmsKeyId,
      'replicationTimes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              BucketV2ReplicationConfigurationRuleDestinationReplicationTime
            >,
            List<Map<String, dynamic>>
          >(
            replicationTimes,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ReplicationConfigurationRuleDestinationReplicationTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageClass': ?storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlTranslations: pulumi.decodeOptionalInput(
        map['accessControlTranslations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ReplicationConfigurationRuleDestinationAccessControlTranslation
              .fromMap,
        ),
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ReplicationConfigurationRuleDestinationMetric.fromMap,
        ),
      ),
      replicaKmsKeyId: pulumi.decodeOptionalInput(
        map['replicaKmsKeyId'],
        pulumi.decodeString,
      ),
      replicationTimes: pulumi.decodeOptionalInput(
        map['replicationTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ReplicationConfigurationRuleDestinationReplicationTime
              .fromMap,
        ),
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
