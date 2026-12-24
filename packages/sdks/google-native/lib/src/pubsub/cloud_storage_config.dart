// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_config.dart';

/// Configuration for a Cloud Storage subscription.
class const CloudStorageConfig({
  /// Optional. If set, message data will be written to Cloud Storage in Avro format.
  final pulumi.Input<AvroConfig?>? avroConfig,

  /// User-provided name for the Cloud Storage bucket. The bucket must be created by the user. The bucket name must be without any prefix like "gs://". See the [bucket naming requirements] (https://cloud.google.com/storage/docs/buckets#naming).
  required final pulumi.Input<String> bucket,

  /// Optional. User-provided prefix for Cloud Storage filename. See the [object naming requirements](https://cloud.google.com/storage/docs/objects#naming).
  final pulumi.Input<String?>? filenamePrefix,

  /// Optional. User-provided suffix for Cloud Storage filename. See the [object naming requirements](https://cloud.google.com/storage/docs/objects#naming). Must not end in "/".
  final pulumi.Input<String?>? filenameSuffix,

  /// Optional. The maximum bytes that can be written to a Cloud Storage file before a new file is created. Min 1 KB, max 10 GiB. The max_bytes limit may be exceeded in cases where messages are larger than the limit.
  final pulumi.Input<String?>? maxBytes,

  /// Optional. The maximum duration that can elapse before a new Cloud Storage file is created. Min 1 minute, max 10 minutes, default 5 minutes. May not exceed the subscription's acknowledgement deadline.
  final pulumi.Input<String?>? maxDuration,

  /// Optional. If set, message data will be written to Cloud Storage in text format.
  final pulumi.Input<Map<String, dynamic>?>? textConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroConfig':
          ?pulumi.Input.mapOptionalInputValue<AvroConfig, Map<String, dynamic>>(
            avroConfig,
            (value) => value.toMap(),
          ),
      'bucket': bucket,
      'filenamePrefix': ?filenamePrefix,
      'filenameSuffix': ?filenameSuffix,
      'maxBytes': ?maxBytes,
      'maxDuration': ?maxDuration,
      'textConfig': ?textConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroConfig: pulumi.decodeOptionalObjectInput(
        map['avroConfig'],
        AvroConfig.fromMap,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filenamePrefix: pulumi.decodeOptionalInput(
        map['filenamePrefix'],
        pulumi.decodeString,
      ),
      filenameSuffix: pulumi.decodeOptionalInput(
        map['filenameSuffix'],
        pulumi.decodeString,
      ),
      maxBytes: pulumi.decodeOptionalInput(
        map['maxBytes'],
        pulumi.decodeString,
      ),
      maxDuration: pulumi.decodeOptionalInput(
        map['maxDuration'],
        pulumi.decodeString,
      ),
      textConfig: pulumi.decodeOptionalInput(
        map['textConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
