// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_cloud_storage_config_avro_config.dart';
import 'subscription_cloud_storage_config_text_config.dart';

class const SubscriptionCloudStorageConfig({
  /// If set, message data will be written to Cloud Storage in Avro format.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionCloudStorageConfigAvroConfig?>? avroConfig,

  /// User-provided name for the Cloud Storage bucket. The bucket must be created by the user. The bucket name must be without any prefix like "gs://".
  required final pulumi.Input<String> bucket,

  /// User-provided format string specifying how to represent datetimes in Cloud Storage filenames.
  final pulumi.Input<String?>? filenameDatetimeFormat,

  /// User-provided prefix for Cloud Storage filename.
  final pulumi.Input<String?>? filenamePrefix,

  /// User-provided suffix for Cloud Storage filename. Must not end in "/".
  final pulumi.Input<String?>? filenameSuffix,

  /// The maximum bytes that can be written to a Cloud Storage file before a new file is created. Min 1 KB, max 10 GiB.
  /// The maxBytes limit may be exceeded in cases where messages are larger than the limit.
  final pulumi.Input<int?>? maxBytes,

  /// The maximum duration that can elapse before a new Cloud Storage file is created. Min 1 minute, max 10 minutes, default 5 minutes.
  /// May not exceed the subscription's acknowledgement deadline.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? maxDuration,

  /// The maximum messages that can be written to a Cloud Storage file before a new file is created. Min 1000 messages.
  final pulumi.Input<int?>? maxMessages,

  /// The service account to use to write to Cloud Storage. If not specified, the Pub/Sub
  /// [service agent](https://cloud.google.com/iam/docs/service-agents),
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// (Output)
  /// An output-only field that indicates whether or not the subscription can receive messages.
  final pulumi.Input<String?>? state,

  /// If set, message data will be written to Cloud Storage in text format.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionCloudStorageConfigTextConfig?>? textConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionCloudStorageConfigAvroConfig,
            Map<String, dynamic>
          >(avroConfig, (value) => value.toMap()),
      'bucket': bucket,
      'filenameDatetimeFormat': ?filenameDatetimeFormat,
      'filenamePrefix': ?filenamePrefix,
      'filenameSuffix': ?filenameSuffix,
      'maxBytes': ?maxBytes,
      'maxDuration': ?maxDuration,
      'maxMessages': ?maxMessages,
      'serviceAccountEmail': ?serviceAccountEmail,
      'state': ?state,
      'textConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionCloudStorageConfigTextConfig,
            Map<String, dynamic>
          >(textConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroConfig: pulumi.decodeOptionalObjectInput(
        map['avroConfig'],
        SubscriptionCloudStorageConfigAvroConfig.fromMap,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filenameDatetimeFormat: pulumi.decodeOptionalInput(
        map['filenameDatetimeFormat'],
        pulumi.decodeString,
      ),
      filenamePrefix: pulumi.decodeOptionalInput(
        map['filenamePrefix'],
        pulumi.decodeString,
      ),
      filenameSuffix: pulumi.decodeOptionalInput(
        map['filenameSuffix'],
        pulumi.decodeString,
      ),
      maxBytes: pulumi.decodeOptionalInput(map['maxBytes'], pulumi.decodeInt),
      maxDuration: pulumi.decodeOptionalInput(
        map['maxDuration'],
        pulumi.decodeString,
      ),
      maxMessages: pulumi.decodeOptionalInput(
        map['maxMessages'],
        pulumi.decodeInt,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      textConfig: pulumi.decodeOptionalObjectInput(
        map['textConfig'],
        SubscriptionCloudStorageConfigTextConfig.fromMap,
      ),
    );
  }
}
