// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsGcsSettings({
  /// Google Cloud Storage Bucket URI for the feed.
  final pulumi.Input<String?>? bucketUri,

  /// (Output)
  /// SA that will read data, this is Storage Transfer Service SA of Customer's
  /// Tenancy Project.
  final pulumi.Input<String?>? chronicleServiceAccount,

  /// Possible values:
  /// NEVER
  /// ON_SUCCESS
  final pulumi.Input<String?>? sourceDeletionOption,

  /// Possible values:
  /// FILES
  /// FOLDERS
  /// FOLDERS_RECURSIVE
  ///
  /// &lt;a name="nestedDetailsGcsV2Settings"&gt;&lt;/a&gt;The `gcsV2Settings` block supports:
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketUri': ?bucketUri,
      'chronicleServiceAccount': ?chronicleServiceAccount,
      'sourceDeletionOption': ?sourceDeletionOption,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketUri: pulumi.decodeOptionalInput(
        map['bucketUri'],
        pulumi.decodeString,
      ),
      chronicleServiceAccount: pulumi.decodeOptionalInput(
        map['chronicleServiceAccount'],
        pulumi.decodeString,
      ),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
