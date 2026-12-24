// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppQuietTime({
  /// Default end time for quiet time in ISO 8601 format. Required if `start` is set.
  final pulumi.Input<String?>? end,

  /// Default start time for quiet time in ISO 8601 format. Required if `end` is set.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': ?end, 'start': ?start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
