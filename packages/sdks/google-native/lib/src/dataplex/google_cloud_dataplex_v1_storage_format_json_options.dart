// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes JSON data format.
class const GoogleCloudDataplexV1StorageFormatJsonOptions({
  /// Optional. The character encoding of the data. Accepts "US-ASCII", "UTF-8" and "ISO-8859-1". Defaults to UTF-8 if not specified.
  final pulumi.Input<String?>? encoding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'encoding': ?encoding};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
    );
  }
}
