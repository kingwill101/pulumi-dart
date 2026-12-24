// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_destination_access_control_translation.dart';
import 'get_bucket_replication_configuration_rule_destination_encryption_configuration.dart';
import 'get_bucket_replication_configuration_rule_destination_metric.dart';
import 'get_bucket_replication_configuration_rule_destination_replication_time.dart';

class const GetBucketReplicationConfigurationRuleDestination({
  /// Configuration block that specifies the overrides to use for object owners on replication. See `accessControlTranslation` Block below.
  required final pulumi.Input<
    List<
      GetBucketReplicationConfigurationRuleDestinationAccessControlTranslation
    >
  >
  accessControlTranslations,

  /// Account ID used to specify the replica ownership.
  required final pulumi.Input<String> account,

  /// Name of the bucket to get the replication configuration for.
  required final pulumi.Input<String> bucket,

  /// Configuration block that provides information about encryption. See `encryptionConfiguration` Block below.
  required final pulumi.Input<
    List<
      GetBucketReplicationConfigurationRuleDestinationEncryptionConfiguration
    >
  >
  encryptionConfigurations,

  /// Configuration block that specifies replication metrics-related settings. See `metrics` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDestinationMetric>
  >
  metrics,

  /// Configuration block that specifies S3 Replication Time Control (S3 RTC). See `replicationTime` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDestinationReplicationTime>
  >
  replicationTimes,

  /// Storage class used to store the object.
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlTranslations':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleDestinationAccessControlTranslation
            >,
            List<Map<String, dynamic>>
          >(
            accessControlTranslations,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationAccessControlTranslation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'account': account,
      'bucket': bucket,
      'encryptionConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleDestinationEncryptionConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metrics':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleDestinationMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicationTimes':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleDestinationReplicationTime
            >,
            List<Map<String, dynamic>>
          >(
            replicationTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationReplicationTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlTranslations: pulumi.decodeInput(
        map['accessControlTranslations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationAccessControlTranslation
              .fromMap,
        ),
      ),
      account: pulumi.decodeInput(map['account'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      encryptionConfigurations: pulumi.decodeInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationEncryptionConfiguration
              .fromMap,
        ),
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationMetric.fromMap,
        ),
      ),
      replicationTimes: pulumi.decodeInput(
        map['replicationTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationReplicationTime
              .fromMap,
        ),
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
