// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_opensearchserverless_configuration_s3_configuration_cloudwatch_logging_options.dart';

class const FirehoseDeliveryStreamOpensearchserverlessConfigurationS3Configuration({
  /// ARN of the S3 bucket.
  required final pulumi.Input<String> bucketArn,

  /// Buffer incoming data for the specified period of time, in seconds, before delivering it to the destination. The default value is 300.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs, before delivering it to the destination. The default value is 5. We recommend setting this value greater than the amount of data you typically ingest into the delivery stream in 10 seconds. For example, if you typically ingest data at 1 MB/sec, set this value to 10 MB or higher.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamOpensearchserverlessConfigurationS3ConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Compression format. If no value is specified, the default is `UNCOMPRESSED`. Other supported values are `GZIP`, `ZIP`, `Snappy`, & `HADOOP_SNAPPY`.
  final pulumi.Input<String?>? compressionFormat,

  /// Prefix added to failed records before writing them to S3. Not currently supported for `redshift` destination. This prefix appears immediately following the bucket name. For information about how to specify this prefix, see [Custom Prefixes for Amazon S3 Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
  final pulumi.Input<String?>? errorOutputPrefix,

  /// KMS key ARN the stream will use to encrypt data. If not set, no encryption will be used.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Extra prefix added in front of the "YYYY/MM/DD/HH" time format prefix that is automatically used for delivered S3 files. Note that if the prefix ends with a slash, it appears as a folder in the S3 bucket.
  final pulumi.Input<String?>? prefix,

  /// ARN of the AWS credentials.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfigurationS3ConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'compressionFormat': ?compressionFormat,
      'errorOutputPrefix': ?errorOutputPrefix,
      'kmsKeyArn': ?kmsKeyArn,
      'prefix': ?prefix,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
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
        FirehoseDeliveryStreamOpensearchserverlessConfigurationS3ConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      compressionFormat: pulumi.decodeOptionalInput(
        map['compressionFormat'],
        pulumi.decodeString,
      ),
      errorOutputPrefix: pulumi.decodeOptionalInput(
        map['errorOutputPrefix'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
