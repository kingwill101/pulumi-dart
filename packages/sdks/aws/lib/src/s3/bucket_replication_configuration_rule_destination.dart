// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_configuration_rule_destination_access_control_translation.dart';
import 'bucket_replication_configuration_rule_destination_metrics.dart';
import 'bucket_replication_configuration_rule_destination_replication_time.dart';

class const BucketReplicationConfigurationRuleDestination({
  /// Overrides to use for object owners on replication. See `accessControlTranslation` Block below for details. Must be used in conjunction with `accountId` owner override configuration.
  final pulumi.Input<
    BucketReplicationConfigurationRuleDestinationAccessControlTranslation?
  >?
  accessControlTranslation,

  /// Account ID to use for overriding the object owner on replication. Must be used in conjunction with `accessControlTranslation` override configuration.
  final pulumi.Input<String?>? accountId,

  /// ARN of the S3 bucket where you want Amazon S3 to store replicas of the object identified by the rule.
  required final pulumi.Input<String> bucket,

  /// Enables replication metrics (required for S3 RTC). See `metrics` Block below for details.
  final pulumi.Input<BucketReplicationConfigurationRuleDestinationMetrics?>?
  metrics,

  /// Destination KMS encryption key ARN for SSE-KMS replication. Must be used in conjunction with `sseKmsEncryptedObjects` source selection criteria.
  final pulumi.Input<String?>? replicaKmsKeyId,

  /// Enables S3 Replication Time Control (S3 RTC). See `replicationTime` Block below for details.
  final pulumi.Input<
    BucketReplicationConfigurationRuleDestinationReplicationTime?
  >?
  replicationTime,

  /// [Storage class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_Destination.html#AmazonS3-Type-Destination-StorageClass) used to store the object. By default, Amazon S3 uses the storage class of the source object to create the object replica.
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlTranslation':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleDestinationAccessControlTranslation,
            Map<String, dynamic>
          >(accessControlTranslation, (value) => value.toMap()),
      'accountId': ?accountId,
      'bucket': bucket,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleDestinationMetrics,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
      'replicaKmsKeyId': ?replicaKmsKeyId,
      'replicationTime':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleDestinationReplicationTime,
            Map<String, dynamic>
          >(replicationTime, (value) => value.toMap()),
      'storageClass': ?storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlTranslation: pulumi.decodeOptionalObjectInput(
        map['accessControlTranslation'],
        BucketReplicationConfigurationRuleDestinationAccessControlTranslation
            .fromMap,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        BucketReplicationConfigurationRuleDestinationMetrics.fromMap,
      ),
      replicaKmsKeyId: pulumi.decodeOptionalInput(
        map['replicaKmsKeyId'],
        pulumi.decodeString,
      ),
      replicationTime: pulumi.decodeOptionalObjectInput(
        map['replicationTime'],
        BucketReplicationConfigurationRuleDestinationReplicationTime.fromMap,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
