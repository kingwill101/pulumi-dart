// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Recurrence Range of an Access Review Schedule Definition.
class const AccessReviewRecurrenceRangeResponse({
  /// The DateTime when the review is scheduled to end. Required if type is endDate
  final pulumi.Input<String?>? endDate,

  /// The number of times to repeat the access review. Required and must be positive if type is numbered.
  final pulumi.Input<int?>? numberOfOccurrences,

  /// The DateTime when the review is scheduled to be start. This could be a date in the future. Required on create.
  final pulumi.Input<String?>? startDate,

  /// The recurrence range type. The possible values are: endDate, noEnd, numbered.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'numberOfOccurrences': ?numberOfOccurrences,
      'startDate': ?startDate,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      numberOfOccurrences: pulumi.decodeOptionalInput(
        map['numberOfOccurrences'],
        pulumi.decodeInt,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
