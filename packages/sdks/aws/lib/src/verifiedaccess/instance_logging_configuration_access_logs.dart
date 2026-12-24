// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_logging_configuration_access_logs_cloudwatch_logs.dart';
import 'instance_logging_configuration_access_logs_kinesis_data_firehose.dart';
import 'instance_logging_configuration_access_logs_s3.dart';

class const InstanceLoggingConfigurationAccessLogs({
  /// Block that specifies configures sending Verified Access logs to CloudWatch Logs. Detailed below.
  final pulumi.Input<InstanceLoggingConfigurationAccessLogsCloudwatchLogs?>?
  cloudwatchLogs,

  /// Whether to include trust data sent by trust providers in the logs.
  final pulumi.Input<bool?>? includeTrustContext,

  /// Block that specifies configures sending Verified Access logs to Kinesis. Detailed below.
  final pulumi.Input<
    InstanceLoggingConfigurationAccessLogsKinesisDataFirehose?
  >?
  kinesisDataFirehose,

  /// Logging version to use. Refer to [VerifiedAccessLogOptions](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_VerifiedAccessLogOptions.html) for the allowed values.
  final pulumi.Input<String?>? logVersion,

  /// Block that specifies configures sending Verified Access logs to S3. Detailed below.
  final pulumi.Input<InstanceLoggingConfigurationAccessLogsS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLoggingConfigurationAccessLogsCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'includeTrustContext': ?includeTrustContext,
      'kinesisDataFirehose':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLoggingConfigurationAccessLogsKinesisDataFirehose,
            Map<String, dynamic>
          >(kinesisDataFirehose, (value) => value.toMap()),
      'logVersion': ?logVersion,
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLoggingConfigurationAccessLogsS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        InstanceLoggingConfigurationAccessLogsCloudwatchLogs.fromMap,
      ),
      includeTrustContext: pulumi.decodeOptionalInput(
        map['includeTrustContext'],
        pulumi.decodeBool,
      ),
      kinesisDataFirehose: pulumi.decodeOptionalObjectInput(
        map['kinesisDataFirehose'],
        InstanceLoggingConfigurationAccessLogsKinesisDataFirehose.fromMap,
      ),
      logVersion: pulumi.decodeOptionalInput(
        map['logVersion'],
        pulumi.decodeString,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        InstanceLoggingConfigurationAccessLogsS3.fromMap,
      ),
    );
  }
}
