// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsHttpsPushGoogleCloudPubsubSettings({
  /// Delimiter to split on for the feed.
  final pulumi.Input<String?>? splitDelimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'splitDelimiter': ?splitDelimiter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      splitDelimiter: pulumi.decodeOptionalInput(
        map['splitDelimiter'],
        pulumi.decodeString,
      ),
    );
  }
}
