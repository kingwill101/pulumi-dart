// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_cloud_storage_config_avro_config.dart';
import 'get_subscription_cloud_storage_config_text_config.dart';

class const GetSubscriptionCloudStorageConfig({
  /// If set, message data will be written to Cloud Storage in Avro format.
  required final pulumi.Input<List<GetSubscriptionCloudStorageConfigAvroConfig>>
  avroConfigs,

  /// User-provided name for the Cloud Storage bucket. The bucket must be created by the user. The bucket name must be without any prefix like "gs://".
  required final pulumi.Input<String> bucket,

  /// User-provided format string specifying how to represent datetimes in Cloud Storage filenames.
  required final pulumi.Input<String> filenameDatetimeFormat,

  /// User-provided prefix for Cloud Storage filename.
  required final pulumi.Input<String> filenamePrefix,

  /// User-provided suffix for Cloud Storage filename. Must not end in "/".
  required final pulumi.Input<String> filenameSuffix,

  /// The maximum bytes that can be written to a Cloud Storage file before a new file is created. Min 1 KB, max 10 GiB.
  /// The maxBytes limit may be exceeded in cases where messages are larger than the limit.
  required final pulumi.Input<int> maxBytes,

  /// The maximum duration that can elapse before a new Cloud Storage file is created. Min 1 minute, max 10 minutes, default 5 minutes.
  /// May not exceed the subscription's acknowledgement deadline.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> maxDuration,

  /// The maximum messages that can be written to a Cloud Storage file before a new file is created. Min 1000 messages.
  required final pulumi.Input<int> maxMessages,

  /// The service account to use to write to Cloud Storage. If not specified, the Pub/Sub
  /// [service agent](https://cloud.google.com/iam/docs/service-agents),
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  required final pulumi.Input<String> serviceAccountEmail,

  /// An output-only field that indicates whether or not the subscription can receive messages.
  required final pulumi.Input<String> state,

  /// If set, message data will be written to Cloud Storage in text format.
  required final pulumi.Input<List<GetSubscriptionCloudStorageConfigTextConfig>>
  textConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroConfigs':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionCloudStorageConfigAvroConfig>,
            List<Map<String, dynamic>>
          >(
            avroConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionCloudStorageConfigAvroConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bucket': bucket,
      'filenameDatetimeFormat': filenameDatetimeFormat,
      'filenamePrefix': filenamePrefix,
      'filenameSuffix': filenameSuffix,
      'maxBytes': maxBytes,
      'maxDuration': maxDuration,
      'maxMessages': maxMessages,
      'serviceAccountEmail': serviceAccountEmail,
      'state': state,
      'textConfigs':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionCloudStorageConfigTextConfig>,
            List<Map<String, dynamic>>
          >(
            textConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionCloudStorageConfigTextConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroConfigs: pulumi.decodeInput(
        map['avroConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionCloudStorageConfigAvroConfig.fromMap,
        ),
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filenameDatetimeFormat: pulumi.decodeInput(
        map['filenameDatetimeFormat'],
        pulumi.decodeString,
      ),
      filenamePrefix: pulumi.decodeInput(
        map['filenamePrefix'],
        pulumi.decodeString,
      ),
      filenameSuffix: pulumi.decodeInput(
        map['filenameSuffix'],
        pulumi.decodeString,
      ),
      maxBytes: pulumi.decodeInput(map['maxBytes'], pulumi.decodeInt),
      maxDuration: pulumi.decodeInput(map['maxDuration'], pulumi.decodeString),
      maxMessages: pulumi.decodeInput(map['maxMessages'], pulumi.decodeInt),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      textConfigs: pulumi.decodeInput(
        map['textConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionCloudStorageConfigTextConfig.fromMap,
        ),
      ),
    );
  }
}
