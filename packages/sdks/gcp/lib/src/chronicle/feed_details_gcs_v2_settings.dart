// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsGcsV2Settings({
  /// Google Cloud Storage Bucket URI for the feed.
  required final pulumi.Input<String> bucketUri,

  /// SA that will read data, this is Storage Transfer Service SA of Customer's
  /// Tenancy Project.
  final pulumi.Input<String?>? chronicleServiceAccount,

  /// Maximum File Age to ingest in days.
  final pulumi.Input<int?>? maxLookbackDays,

  /// Possible values:
  /// NEVER
  /// ON_SUCCESS
  final pulumi.Input<String?>? sourceDeletionOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketUri': bucketUri,
      'chronicleServiceAccount': ?chronicleServiceAccount,
      'maxLookbackDays': ?maxLookbackDays,
      'sourceDeletionOption': ?sourceDeletionOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketUri: pulumi.decodeInput(map['bucketUri'], pulumi.decodeString),
      chronicleServiceAccount: pulumi.decodeOptionalInput(
        map['chronicleServiceAccount'],
        pulumi.decodeString,
      ),
      maxLookbackDays: pulumi.decodeOptionalInput(
        map['maxLookbackDays'],
        pulumi.decodeInt,
      ),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
    );
  }
}
