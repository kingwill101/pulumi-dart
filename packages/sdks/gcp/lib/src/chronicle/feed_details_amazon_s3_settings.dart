// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_amazon_s3_settings_authentication.dart';

class const FeedDetailsAmazonS3Settings({
  /// Amazon S3 auth.
  final pulumi.Input<FeedDetailsAmazonS3SettingsAuthentication?>?
  authentication,

  /// S3 URI.
  required final pulumi.Input<String> s3Uri,

  /// Possible values:
  /// SOURCE_DELETION_NEVER
  /// SOURCE_DELETION_ON_SUCCESS
  /// SOURCE_DELETION_ON_SUCCESS_FILES_ONLY
  required final pulumi.Input<String> sourceDeletionOption,

  /// Possible values:
  /// FILES
  /// FOLDERS
  /// FOLDERS_RECURSIVE
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAmazonS3SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      's3Uri': s3Uri,
      'sourceDeletionOption': sourceDeletionOption,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsAmazonS3SettingsAuthentication.fromMap,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      sourceDeletionOption: pulumi.decodeInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
