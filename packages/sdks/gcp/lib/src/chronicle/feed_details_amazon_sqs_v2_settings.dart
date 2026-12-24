// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_amazon_sqs_v2_settings_authentication.dart';

class const FeedDetailsAmazonSqsV2Settings({
  /// A message containing fields used to authenticate with Amazon SQS.
  required final pulumi.Input<FeedDetailsAmazonSqsV2SettingsAuthentication>
  authentication,

  /// SA that will read data, this is Storage Transfer Service SA of Customer's
  /// Tenancy Project.
  final pulumi.Input<String?>? chronicleServiceAccount,

  /// Maximum File Age to ingest in days.
  final pulumi.Input<int?>? maxLookbackDays,

  /// Amazon Resource Name(ARN) of the queue.
  required final pulumi.Input<String> queue,

  /// S3 URI.
  required final pulumi.Input<String> s3Uri,

  /// Possible values:
  /// NEVER
  /// ON_SUCCESS
  final pulumi.Input<String?>? sourceDeletionOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            FeedDetailsAmazonSqsV2SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'chronicleServiceAccount': ?chronicleServiceAccount,
      'maxLookbackDays': ?maxLookbackDays,
      'queue': queue,
      's3Uri': s3Uri,
      'sourceDeletionOption': ?sourceDeletionOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        FeedDetailsAmazonSqsV2SettingsAuthentication.fromMap,
      ),
      chronicleServiceAccount: pulumi.decodeOptionalInput(
        map['chronicleServiceAccount'],
        pulumi.decodeString,
      ),
      maxLookbackDays: pulumi.decodeOptionalInput(
        map['maxLookbackDays'],
        pulumi.decodeInt,
      ),
      queue: pulumi.decodeInput(map['queue'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
    );
  }
}
