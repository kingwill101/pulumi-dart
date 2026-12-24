// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day.dart';

/// Daily retention format.
class const DailyRetentionFormat({
  /// List of days of the month.
  final pulumi.Input<List<Day>?>? daysOfTheMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfTheMonth':
          ?pulumi.Input.mapOptionalInputValue<
            List<Day>,
            List<Map<String, dynamic>>
          >(
            daysOfTheMonth,
            (value) => pulumi.Input.encodeList<Day, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfTheMonth: pulumi.decodeOptionalInput(
        map['daysOfTheMonth'],
        (value) => pulumi.decodeObjectList(value, Day.fromMap),
      ),
    );
  }
}
