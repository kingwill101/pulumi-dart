// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ViewDataFilterExpressionTimeRange({
  /// Inclusive start date of the time range.
  required final pulumi.Input<String> beginDateInclusive,

  /// Inclusive end date of the time range.
  required final pulumi.Input<String> endDateInclusive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beginDateInclusive': beginDateInclusive,
      'endDateInclusive': endDateInclusive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beginDateInclusive: pulumi.decodeInput(
        map['beginDateInclusive'],
        pulumi.decodeString,
      ),
      endDateInclusive: pulumi.decodeInput(
        map['endDateInclusive'],
        pulumi.decodeString,
      ),
    );
  }
}
