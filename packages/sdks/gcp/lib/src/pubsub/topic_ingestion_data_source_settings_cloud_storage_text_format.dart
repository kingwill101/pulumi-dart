// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicIngestionDataSourceSettingsCloudStorageTextFormat({
  /// The delimiter to use when using the 'text' format. Each line of text as
  /// specified by the delimiter will be set to the 'data' field of a Pub/Sub
  /// message. When unset, '\n' is used.
  final pulumi.Input<String?>? delimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delimiter': ?delimiter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
    );
  }
}
