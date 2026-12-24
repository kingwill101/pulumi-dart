// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_object_key_format_response.dart';

/// Definition of LoggingConfiguration
class const LoggingConfigurationResponse({
  /// The name of the bucket where Amazon S3 should store server access log files. You can store log files in any bucket that you own. By default, logs are stored in the bucket where the ``LoggingConfiguration`` property is defined.
  final pulumi.Input<String?>? destinationBucketName,

  /// A prefix for all log object keys. If you store log files from multiple Amazon S3 buckets in a single bucket, you can use a prefix to distinguish which log files came from which bucket.
  final pulumi.Input<String?>? logFilePrefix,

  /// Amazon S3 key format for log objects. Only one format, either PartitionedPrefix or SimplePrefix, is allowed. Describes the key format for server access log file in the target bucket. You can choose between SimplePrefix and PartitionedPrefix.
  final pulumi.Input<TargetObjectKeyFormatResponse?>? targetObjectKeyFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationBucketName': ?destinationBucketName,
      'logFilePrefix': ?logFilePrefix,
      'targetObjectKeyFormat':
          ?pulumi.Input.mapOptionalInputValue<
            TargetObjectKeyFormatResponse,
            Map<String, dynamic>
          >(targetObjectKeyFormat, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationBucketName: pulumi.decodeOptionalInput(
        map['destinationBucketName'],
        pulumi.decodeString,
      ),
      logFilePrefix: pulumi.decodeOptionalInput(
        map['logFilePrefix'],
        pulumi.decodeString,
      ),
      targetObjectKeyFormat: pulumi.decodeOptionalObjectInput(
        map['targetObjectKeyFormat'],
        TargetObjectKeyFormatResponse.fromMap,
      ),
    );
  }
}
