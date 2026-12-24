// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_destination_pubsub_subscription_pubsub_subscription_cloud_storage_config_avro_config.dart';

class const ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionCloudStorageConfig({
  /// If set, message data will be written to Cloud Storage in Avro format.
  /// Structure is documented below.
  final pulumi.Input<
    ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionCloudStorageConfigAvroConfig?
  >?
  avroConfig,

  /// User-provided name for the Cloud Storage bucket. The bucket must be created by the user.
  /// The bucket name must be without any prefix like "gs://". See the
  /// [bucket naming requirements](https://cloud.google.com/storage/docs/buckets#naming).
  final pulumi.Input<String?>? bucket,

  /// User-provided format string specifying how to represent datetimes in Cloud Storage filenames.
  /// See the [datetime format guidance](https://cloud.google.com/pubsub/docs/create-cloudstorage-subscription#file_names).
  final pulumi.Input<String?>? filenameDatetimeFormat,

  /// User-provided prefix for Cloud Storage filename. See the
  /// [object naming requirements](https://cloud.google.com/storage/docs/objects#naming).
  final pulumi.Input<String?>? filenamePrefix,

  /// User-provided suffix for Cloud Storage filename. See the
  /// [object naming requirements](https://cloud.google.com/storage/docs/objects#naming).
  /// Must not end in "/".
  final pulumi.Input<String?>? filenameSuffix,

  /// The maximum bytes that can be written to a Cloud Storage file before a new file is created.
  /// Min 1 KB, max 10 GiB. The maxBytes limit may be exceeded in cases where messages are larger
  /// than the limit.
  final pulumi.Input<String?>? maxBytes,

  /// The maximum duration that can elapse before a new Cloud Storage file is created.
  /// Min 1 minute, max 10 minutes, default 5 minutes. May not exceed the subscription's
  /// acknowledgement deadline.
  final pulumi.Input<String?>? maxDuration,

  /// The maximum number of messages that can be written to a Cloud Storage file before a new file
  /// is created. Min 1000 messages.
  final pulumi.Input<String?>? maxMessages,

  /// The service account to use to write to Cloud Storage. The subscription creator or updater that
  /// specifies this field must have `iam.serviceAccounts.actAs` permission on the service account.
  /// If not specified, the Pub/Sub service agent,
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  final pulumi.Input<String?>? serviceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionCloudStorageConfigAvroConfig,
            Map<String, dynamic>
          >(avroConfig, (value) => value.toMap()),
      'bucket': ?bucket,
      'filenameDatetimeFormat': ?filenameDatetimeFormat,
      'filenamePrefix': ?filenamePrefix,
      'filenameSuffix': ?filenameSuffix,
      'maxBytes': ?maxBytes,
      'maxDuration': ?maxDuration,
      'maxMessages': ?maxMessages,
      'serviceAccountEmail': ?serviceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroConfig: pulumi.decodeOptionalObjectInput(
        map['avroConfig'],
        ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionCloudStorageConfigAvroConfig
            .fromMap,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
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
      maxBytes: pulumi.decodeOptionalInput(
        map['maxBytes'],
        pulumi.decodeString,
      ),
      maxDuration: pulumi.decodeOptionalInput(
        map['maxDuration'],
        pulumi.decodeString,
      ),
      maxMessages: pulumi.decodeOptionalInput(
        map['maxMessages'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
