// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A date range. For example, between '2022-12-23' and '2023-01-05'.
class const DateSpanResponse({
  /// The end date of the date span.
  required final pulumi.Input<String> end,

  /// The start date of the date span.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
