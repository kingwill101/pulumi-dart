// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of the week.
class const DayResponse({
  /// Date of the month
  final pulumi.Input<int?>? date,

  /// Whether Date is last date of month
  final pulumi.Input<bool?>? isLast,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'date': ?date, 'isLast': ?isLast};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeOptionalInput(map['date'], pulumi.decodeInt),
      isLast: pulumi.decodeOptionalInput(map['isLast'], pulumi.decodeBool),
    );
  }
}
