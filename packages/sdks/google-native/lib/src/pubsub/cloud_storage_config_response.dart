// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_config_response.dart';

/// Configuration for a Cloud Storage subscription.
class const CloudStorageConfigResponse({
  /// Optional. If set, message data will be written to Cloud Storage in Avro format.
  required final pulumi.Input<AvroConfigResponse> avroConfig,

  /// User-provided name for the Cloud Storage bucket. The bucket must be created by the user. The bucket name must be without any prefix like "gs://". See the [bucket naming requirements] (https://cloud.google.com/storage/docs/buckets#naming).
  required final pulumi.Input<String> bucket,

  /// Optional. User-provided prefix for Cloud Storage filename. See the [object naming requirements](https://cloud.google.com/storage/docs/objects#naming).
  required final pulumi.Input<String> filenamePrefix,

  /// Optional. User-provided suffix for Cloud Storage filename. See the [object naming requirements](https://cloud.google.com/storage/docs/objects#naming). Must not end in "/".
  required final pulumi.Input<String> filenameSuffix,

  /// Optional. The maximum bytes that can be written to a Cloud Storage file before a new file is created. Min 1 KB, max 10 GiB. The max_bytes limit may be exceeded in cases where messages are larger than the limit.
  required final pulumi.Input<String> maxBytes,

  /// Optional. The maximum duration that can elapse before a new Cloud Storage file is created. Min 1 minute, max 10 minutes, default 5 minutes. May not exceed the subscription's acknowledgement deadline.
  required final pulumi.Input<String> maxDuration,

  /// An output-only field that indicates whether or not the subscription can receive messages.
  required final pulumi.Input<String> state,

  /// Optional. If set, message data will be written to Cloud Storage in text format.
  required final pulumi.Input<Map<String, dynamic>> textConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroConfig':
          pulumi.Input.mapInputValue<AvroConfigResponse, Map<String, dynamic>>(
            avroConfig,
            (value) => value.toMap(),
          ),
      'bucket': bucket,
      'filenamePrefix': filenamePrefix,
      'filenameSuffix': filenameSuffix,
      'maxBytes': maxBytes,
      'maxDuration': maxDuration,
      'state': state,
      'textConfig': textConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroConfig: pulumi.decodeObjectInput(
        map['avroConfig'],
        AvroConfigResponse.fromMap,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filenamePrefix: pulumi.decodeInput(
        map['filenamePrefix'],
        pulumi.decodeString,
      ),
      filenameSuffix: pulumi.decodeInput(
        map['filenameSuffix'],
        pulumi.decodeString,
      ),
      maxBytes: pulumi.decodeInput(map['maxBytes'], pulumi.decodeString),
      maxDuration: pulumi.decodeInput(map['maxDuration'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      textConfig: pulumi.decodeInput(
        map['textConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
