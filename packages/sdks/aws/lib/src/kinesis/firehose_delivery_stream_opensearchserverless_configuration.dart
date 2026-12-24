// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_opensearchserverless_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_opensearchserverless_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_opensearchserverless_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_opensearchserverless_configuration_vpc_config.dart';

class const FirehoseDeliveryStreamOpensearchserverlessConfiguration({
  /// Buffer incoming data for the specified period of time, in seconds between 0 to 900, before delivering it to the destination.  The default value is 300s.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 to 100, before delivering it to the destination.  The default value is 5MB.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchserverlessConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Endpoint to use when communicating with the collection in the Serverless offering for Amazon OpenSearch Service.
  required final pulumi.Input<String> collectionEndpoint,

  /// Serverless offering for Amazon OpenSearch Service index name.
  required final pulumi.Input<String> indexName,

  /// Data processing configuration.  See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// After an initial failure to deliver to the Serverless offering for Amazon OpenSearch Service, the total amount of time, in seconds between 0 to 7200, during which Kinesis Data Firehose retries delivery (including the first attempt).  After this time has elapsed, the failed documents are written to Amazon S3.  The default value is 300s.  There will be no retry if the value is 0.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the IAM role to be assumed by Kinesis Data Firehose for calling the Serverless offering for Amazon OpenSearch Service Configuration API and for indexing documents.  The pattern needs to be `arn:.*`.
  required final pulumi.Input<String> roleArn,

  /// How documents should be delivered to Amazon S3.  Valid values are `FailedDocumentsOnly` and `AllDocuments`.  Default value is `FailedDocumentsOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamOpensearchserverlessConfigurationS3Configuration
  >
  s3Configuration,

  /// VPC configuration for the delivery stream to connect to OpenSearch Serverless associated with the VPC. See `vpcConfig` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchserverlessConfigurationVpcConfig?
  >?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'collectionEndpoint': collectionEndpoint,
      'indexName': indexName,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfigurationVpcConfig,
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
        FirehoseDeliveryStreamOpensearchserverlessConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      collectionEndpoint: pulumi.decodeInput(
        map['collectionEndpoint'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfiguration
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
        FirehoseDeliveryStreamOpensearchserverlessConfigurationS3Configuration
            .fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        FirehoseDeliveryStreamOpensearchserverlessConfigurationVpcConfig
            .fromMap,
      ),
    );
  }
}
