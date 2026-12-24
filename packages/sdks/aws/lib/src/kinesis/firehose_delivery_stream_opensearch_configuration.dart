// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_opensearch_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_opensearch_configuration_document_id_options.dart';
import 'firehose_delivery_stream_opensearch_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_opensearch_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_opensearch_configuration_vpc_config.dart';

class const FirehoseDeliveryStreamOpensearchConfiguration({
  /// Buffer incoming data for the specified period of time, in seconds between 0 to 900, before delivering it to the destination.  The default value is 300s.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 to 100, before delivering it to the destination.  The default value is 5MB.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Endpoint to use when communicating with the cluster. Conflicts with `domainArn`.
  final pulumi.Input<String?>? clusterEndpoint,

  /// Method for setting up document ID. See `documentIdOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchConfigurationDocumentIdOptions?
  >?
  documentIdOptions,

  /// ARN of the Amazon ES domain.  The pattern needs to be `arn:.*`.  Conflicts with `clusterEndpoint`.
  final pulumi.Input<String?>? domainArn,

  /// OpenSearch index name.
  required final pulumi.Input<String> indexName,

  /// OpenSearch index rotation period.  Index rotation appends a timestamp to the IndexName to facilitate expiration of old data.  Valid values are `NoRotation`, `OneHour`, `OneDay`, `OneWeek`, and `OneMonth`.  The default value is `OneDay`.
  final pulumi.Input<String?>? indexRotationPeriod,

  /// Data processing configuration. See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// After an initial failure to deliver to Amazon OpenSearch, the total amount of time, in seconds between 0 to 7200, during which Firehose re-attempts delivery (including the first attempt).  After this time has elapsed, the failed documents are written to Amazon S3.  The default value is 300s.  There will be no retry if the value is 0.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the IAM role to be assumed by Firehose for calling the Amazon ES Configuration API and for indexing documents.  The IAM role must have permission for `DescribeDomain`, `DescribeDomains`, and `DescribeDomainConfig`.  The pattern needs to be `arn:.*`.
  required final pulumi.Input<String> roleArn,

  /// How documents should be delivered to Amazon S3.  Valid values are `FailedDocumentsOnly` and `AllDocuments`.  Default value is `FailedDocumentsOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamOpensearchConfigurationS3Configuration
  >
  s3Configuration,

  /// Elasticsearch type name with maximum length of 100 characters. Types are deprecated in OpenSearch_1.1. TypeName must be empty.
  final pulumi.Input<String?>? typeName,

  /// VPC configuration for the delivery stream to connect to OpenSearch associated with the VPC. See `vpcConfig` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamOpensearchConfigurationVpcConfig?>?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'clusterEndpoint': ?clusterEndpoint,
      'documentIdOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchConfigurationDocumentIdOptions,
            Map<String, dynamic>
          >(documentIdOptions, (value) => value.toMap()),
      'domainArn': ?domainArn,
      'indexName': indexName,
      'indexRotationPeriod': ?indexRotationPeriod,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamOpensearchConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'typeName': ?typeName,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchConfigurationVpcConfig,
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
        FirehoseDeliveryStreamOpensearchConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      clusterEndpoint: pulumi.decodeOptionalInput(
        map['clusterEndpoint'],
        pulumi.decodeString,
      ),
      documentIdOptions: pulumi.decodeOptionalObjectInput(
        map['documentIdOptions'],
        FirehoseDeliveryStreamOpensearchConfigurationDocumentIdOptions.fromMap,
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
        FirehoseDeliveryStreamOpensearchConfigurationProcessingConfiguration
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
        FirehoseDeliveryStreamOpensearchConfigurationS3Configuration.fromMap,
      ),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        FirehoseDeliveryStreamOpensearchConfigurationVpcConfig.fromMap,
      ),
    );
  }
}
