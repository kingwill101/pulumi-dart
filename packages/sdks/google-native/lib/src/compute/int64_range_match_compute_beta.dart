// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HttpRouteRuleMatch criteria for field values that must stay within the specified integer range.
class const Int64RangeMatchComputeBeta({
  /// The end of the range (exclusive) in signed long integer format.
  final pulumi.Input<String?>? rangeEnd,

  /// The start of the range (inclusive) in signed long integer format.
  final pulumi.Input<String?>? rangeStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rangeEnd': ?rangeEnd, 'rangeStart': ?rangeStart};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rangeEnd: pulumi.decodeOptionalInput(
        map['rangeEnd'],
        pulumi.decodeString,
      ),
      rangeStart: pulumi.decodeOptionalInput(
        map['rangeStart'],
        pulumi.decodeString,
      ),
    );
  }
}
