// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_elasticsearch_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_elasticsearch_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_elasticsearch_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_elasticsearch_configuration_vpc_config.dart';

class const FirehoseDeliveryStreamElasticsearchConfiguration({
  /// Buffer incoming data for the specified period of time, in seconds between 0 to 900, before delivering it to the destination.  The default value is 300s.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 to 100, before delivering it to the destination.  The default value is 5MB.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamElasticsearchConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Endpoint to use when communicating with the cluster. Conflicts with `domainArn`.
  final pulumi.Input<String?>? clusterEndpoint,

  /// ARN of the Amazon ES domain.  The pattern needs to be `arn:.*`.  Conflicts with `clusterEndpoint`.
  final pulumi.Input<String?>? domainArn,

  /// Elasticsearch index name.
  required final pulumi.Input<String> indexName,

  /// Elasticsearch index rotation period.  Index rotation appends a timestamp to the IndexName to facilitate expiration of old data.  Valid values are `NoRotation`, `OneHour`, `OneDay`, `OneWeek`, and `OneMonth`.  The default value is `OneDay`.
  final pulumi.Input<String?>? indexRotationPeriod,

  /// Data processing configuration.  See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// After an initial failure to deliver to Amazon Elasticsearch, the total amount of time, in seconds between 0 to 7200, during which Firehose re-attempts delivery (including the first attempt).  After this time has elapsed, the failed documents are written to Amazon S3.  The default value is 300s.  There will be no retry if the value is 0.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the IAM role to be assumed by Firehose for calling the Amazon ES Configuration API and for indexing documents.  The IAM role must have permission for `DescribeElasticsearchDomain`, `DescribeElasticsearchDomains`, and `DescribeElasticsearchDomainConfig`.  The pattern needs to be `arn:.*`.
  required final pulumi.Input<String> roleArn,

  /// How documents should be delivered to Amazon S3.  Valid values are `FailedDocumentsOnly` and `AllDocuments`.  Default value is `FailedDocumentsOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamElasticsearchConfigurationS3Configuration
  >
  s3Configuration,

  /// Elasticsearch type name with maximum length of 100 characters.
  final pulumi.Input<String?>? typeName,

  /// VPC configuration for the delivery stream to connect to Elastic Search associated with the VPC. See `vpcConfig` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamElasticsearchConfigurationVpcConfig?
  >?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamElasticsearchConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'clusterEndpoint': ?clusterEndpoint,
      'domainArn': ?domainArn,
      'indexName': indexName,
      'indexRotationPeriod': ?indexRotationPeriod,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamElasticsearchConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'typeName': ?typeName,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamElasticsearchConfigurationVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferingInterval: pulumi.decodeOptionalInput(
        map['bufferingInterval'],
        pulumi.decodeInt,
      ),
      bufferingSize: pulumi.decodeOptionalInput(
        map['bufferingSize'],
        pulumi.decodeInt,
      ),
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        FirehoseDeliveryStreamElasticsearchConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      clusterEndpoint: pulumi.decodeOptionalInput(
        map['clusterEndpoint'],
        pulumi.decodeString,
      ),
      domainArn: pulumi.decodeOptionalInput(
        map['domainArn'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      indexRotationPeriod: pulumi.decodeOptionalInput(
        map['indexRotationPeriod'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfiguration
            .fromMap,
      ),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
      s3Configuration: pulumi.decodeObjectInput(
        map['s3Configuration'],
        FirehoseDeliveryStreamElasticsearchConfigurationS3Configuration.fromMap,
      ),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        FirehoseDeliveryStreamElasticsearchConfigurationVpcConfig.fromMap,
      ),
    );
  }
}
