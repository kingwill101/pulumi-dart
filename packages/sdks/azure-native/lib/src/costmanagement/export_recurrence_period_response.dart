// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The start and end date for recurrence schedule.
class const ExportRecurrencePeriodResponse({
  /// The start date of recurrence.
  required final pulumi.Input<String> from,

  /// The end date of recurrence.
  final pulumi.Input<String?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'to': ?to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
