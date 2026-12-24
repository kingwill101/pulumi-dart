// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Timestamp value type.
class const GoogleCloudContentwarehouseV1TimestampValueResponse({
  /// The string must represent a valid instant in UTC and is parsed using java.time.format.DateTimeFormatter.ISO_INSTANT. e.g. "2013-09-29T18:46:19Z"
  required final pulumi.Input<String> textValue,

  /// Timestamp value
  required final pulumi.Input<String> timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'textValue': textValue,
      'timestampValue': timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      textValue: pulumi.decodeInput(map['textValue'], pulumi.decodeString),
      timestampValue: pulumi.decodeInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
