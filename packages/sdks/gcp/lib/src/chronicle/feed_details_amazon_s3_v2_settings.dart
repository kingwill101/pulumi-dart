// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_amazon_s3_v2_settings_authentication.dart';

class const FeedDetailsAmazonS3V2Settings({
  /// A message containing fields used to authenticate with Amazon S3.
  required final pulumi.Input<FeedDetailsAmazonS3V2SettingsAuthentication>
  authentication,

  /// SA that will read data, this is Storage Transfer Service SA of Customer's
  /// Tenancy Project.
  final pulumi.Input<String?>? chronicleServiceAccount,

  /// Maximum File Age to ingest in days.
  final pulumi.Input<int?>? maxLookbackDays,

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
            FeedDetailsAmazonS3V2SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'chronicleServiceAccount': ?chronicleServiceAccount,
      'maxLookbackDays': ?maxLookbackDays,
      's3Uri': s3Uri,
      'sourceDeletionOption': ?sourceDeletionOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        FeedDetailsAmazonS3V2SettingsAuthentication.fromMap,
      ),
      chronicleServiceAccount: pulumi.decodeOptionalInput(
        map['chronicleServiceAccount'],
        pulumi.decodeString,
      ),
      maxLookbackDays: pulumi.decodeOptionalInput(
        map['maxLookbackDays'],
        pulumi.decodeInt,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
    );
  }
}
