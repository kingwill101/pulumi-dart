// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workgroup_configuration_customer_content_encryption_configuration.dart';
import 'workgroup_configuration_engine_version.dart';
import 'workgroup_configuration_identity_center_configuration.dart';
import 'workgroup_configuration_managed_query_results_configuration.dart';
import 'workgroup_configuration_monitoring_configuration.dart';
import 'workgroup_configuration_query_results_s3_access_grants_configuration.dart';
import 'workgroup_configuration_result_configuration.dart';

class const WorkgroupConfiguration({
  /// Integer for the upper data usage limit (cutoff) for the amount of bytes a single query in a workgroup is allowed to scan. Must be at least `10485760`.
  final pulumi.Input<int?>? bytesScannedCutoffPerQuery,

  /// Configuration block to specify the KMS key that is used to encrypt the user's data stores in Athena. This setting applies to the PySpark engine for Athena notebooks. See Customer Content Encryption Configuration below.
  final pulumi.Input<
    WorkgroupConfigurationCustomerContentEncryptionConfiguration?
  >?
  customerContentEncryptionConfiguration,

  /// Boolean indicating whether a minimum level of encryption is enforced for the workgroup for query and calculation results written to Amazon S3.
  final pulumi.Input<bool?>? enableMinimumEncryptionConfiguration,

  /// Boolean whether the settings for the workgroup override client-side settings. For more information, see [Workgroup Settings Override Client-Side Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html). Defaults to `true`.
  final pulumi.Input<bool?>? enforceWorkgroupConfiguration,

  /// Configuration block for the Athena Engine Versioning. For more information, see [Athena Engine Versioning](https://docs.aws.amazon.com/athena/latest/ug/engine-versions.html). See Engine Version below.
  final pulumi.Input<WorkgroupConfigurationEngineVersion?>? engineVersion,

  /// Role used to access user resources in notebook sessions and IAM Identity Center enabled workgroups. The property is required for IAM Identity Center enabled workgroups.
  final pulumi.Input<String?>? executionRole,

  /// Configuration block to set up an IAM Identity Center enabled workgroup. See Identity Center Configuration below.
  final pulumi.Input<WorkgroupConfigurationIdentityCenterConfiguration?>?
  identityCenterConfiguration,

  /// Configuration block for storing results in Athena owned storage. See Managed Query Results Configuration below.
  final pulumi.Input<WorkgroupConfigurationManagedQueryResultsConfiguration?>?
  managedQueryResultsConfiguration,

  /// Configuration block for managed log persistence, delivering logs to Amazon S3 buckets, Amazon CloudWatch log groups etc. Only applicable to Apache Spark engine. See Monitoring Configuration below.
  final pulumi.Input<WorkgroupConfigurationMonitoringConfiguration?>?
  monitoringConfiguration,

  /// Boolean whether Amazon CloudWatch metrics are enabled for the workgroup. Defaults to `true`.
  final pulumi.Input<bool?>? publishCloudwatchMetricsEnabled,

  /// Configuration block for S3 access grants. See Query Results S3 Access Grants Configuration below.
  final pulumi.Input<
    WorkgroupConfigurationQueryResultsS3AccessGrantsConfiguration?
  >?
  queryResultsS3AccessGrantsConfiguration,

  /// If set to true , allows members assigned to a workgroup to reference Amazon S3 Requester Pays buckets in queries. If set to false , workgroup members cannot query data from Requester Pays buckets, and queries that retrieve data from Requester Pays buckets cause an error. The default is false . For more information about Requester Pays buckets, see [Requester Pays Buckets](https://docs.aws.amazon.com/AmazonS3/latest/dev/RequesterPaysBuckets.html) in the S3 Developer Guide.
  final pulumi.Input<bool?>? requesterPaysEnabled,

  /// Configuration block with result settings. See Result Configuration below.
  final pulumi.Input<WorkgroupConfigurationResultConfiguration?>?
  resultConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesScannedCutoffPerQuery': ?bytesScannedCutoffPerQuery,
      'customerContentEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationCustomerContentEncryptionConfiguration,
            Map<String, dynamic>
          >(customerContentEncryptionConfiguration, (value) => value.toMap()),
      'enableMinimumEncryptionConfiguration':
          ?enableMinimumEncryptionConfiguration,
      'enforceWorkgroupConfiguration': ?enforceWorkgroupConfiguration,
      'engineVersion':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationEngineVersion,
            Map<String, dynamic>
          >(engineVersion, (value) => value.toMap()),
      'executionRole': ?executionRole,
      'identityCenterConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationIdentityCenterConfiguration,
            Map<String, dynamic>
          >(identityCenterConfiguration, (value) => value.toMap()),
      'managedQueryResultsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationManagedQueryResultsConfiguration,
            Map<String, dynamic>
          >(managedQueryResultsConfiguration, (value) => value.toMap()),
      'monitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationMonitoringConfiguration,
            Map<String, dynamic>
          >(monitoringConfiguration, (value) => value.toMap()),
      'publishCloudwatchMetricsEnabled': ?publishCloudwatchMetricsEnabled,
      'queryResultsS3AccessGrantsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationQueryResultsS3AccessGrantsConfiguration,
            Map<String, dynamic>
          >(queryResultsS3AccessGrantsConfiguration, (value) => value.toMap()),
      'requesterPaysEnabled': ?requesterPaysEnabled,
      'resultConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupConfigurationResultConfiguration,
            Map<String, dynamic>
          >(resultConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesScannedCutoffPerQuery: pulumi.decodeOptionalInput(
        map['bytesScannedCutoffPerQuery'],
        pulumi.decodeInt,
      ),
      customerContentEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['customerContentEncryptionConfiguration'],
        WorkgroupConfigurationCustomerContentEncryptionConfiguration.fromMap,
      ),
      enableMinimumEncryptionConfiguration: pulumi.decodeOptionalInput(
        map['enableMinimumEncryptionConfiguration'],
        pulumi.decodeBool,
      ),
      enforceWorkgroupConfiguration: pulumi.decodeOptionalInput(
        map['enforceWorkgroupConfiguration'],
        pulumi.decodeBool,
      ),
      engineVersion: pulumi.decodeOptionalObjectInput(
        map['engineVersion'],
        WorkgroupConfigurationEngineVersion.fromMap,
      ),
      executionRole: pulumi.decodeOptionalInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      identityCenterConfiguration: pulumi.decodeOptionalObjectInput(
        map['identityCenterConfiguration'],
        WorkgroupConfigurationIdentityCenterConfiguration.fromMap,
      ),
      managedQueryResultsConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedQueryResultsConfiguration'],
        WorkgroupConfigurationManagedQueryResultsConfiguration.fromMap,
      ),
      monitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['monitoringConfiguration'],
        WorkgroupConfigurationMonitoringConfiguration.fromMap,
      ),
      publishCloudwatchMetricsEnabled: pulumi.decodeOptionalInput(
        map['publishCloudwatchMetricsEnabled'],
        pulumi.decodeBool,
      ),
      queryResultsS3AccessGrantsConfiguration: pulumi.decodeOptionalObjectInput(
        map['queryResultsS3AccessGrantsConfiguration'],
        WorkgroupConfigurationQueryResultsS3AccessGrantsConfiguration.fromMap,
      ),
      requesterPaysEnabled: pulumi.decodeOptionalInput(
        map['requesterPaysEnabled'],
        pulumi.decodeBool,
      ),
      resultConfiguration: pulumi.decodeOptionalObjectInput(
        map['resultConfiguration'],
        WorkgroupConfigurationResultConfiguration.fromMap,
      ),
    );
  }
}
