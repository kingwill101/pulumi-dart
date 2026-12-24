import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_recurrence.dart';
import 'monthly_recurrence.dart';
import 'weekly_recurrence.dart';

/// Scheduling configuration for a given alert processing rule.
class const Schedule({
  /// Scheduling effective from time. Date-Time in ISO-8601 format without timezone suffix.
  final pulumi.Input<String?>? effectiveFrom,

  /// Scheduling effective until time. Date-Time in ISO-8601 format without timezone suffix.
  final pulumi.Input<String?>? effectiveUntil,

  /// List of recurrences.
  final pulumi.Input<List<dynamic>?>? recurrences,

  /// Scheduling time zone.
  final pulumi.Input<String?>? timeZone,
}) {
  /// Typed view of [recurrences].
  pulumi.Output<List<ScheduleRecurrencesUnion>?>? get recurrencesValue =>
      recurrences?.toOutput().apply<List<ScheduleRecurrencesUnion>?>(
        (value) => pulumi.decodeOptional<List<ScheduleRecurrencesUnion>>(
          value,
          (items) => pulumi.decodeList<ScheduleRecurrencesUnion>(
            items,
            ScheduleRecurrencesUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveFrom': ?effectiveFrom,
      'effectiveUntil': ?effectiveUntil,
      'recurrences': ?recurrences,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveFrom: pulumi.decodeOptionalInput(
        map['effectiveFrom'],
        pulumi.decodeString,
      ),
      effectiveUntil: pulumi.decodeOptionalInput(
        map['effectiveUntil'],
        pulumi.decodeString,
      ),
      recurrences: pulumi.decodeOptionalInput(
        map['recurrences'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'recurrenceType' wire property.
sealed class ScheduleRecurrencesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScheduleRecurrencesUnion item => item,
    DailyRecurrence item => ScheduleRecurrencesUnionAsDailyRecurrence(item),
    MonthlyRecurrence item => ScheduleRecurrencesUnionAsMonthlyRecurrence(item),
    WeeklyRecurrence item => ScheduleRecurrencesUnionAsWeeklyRecurrence(item),
    Map map => pulumi.decodeObject(map, ScheduleRecurrencesUnion.fromMap),
    _ => throw FormatException('Invalid ScheduleRecurrencesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['recurrenceType']) {
    'Daily' => ScheduleRecurrencesUnionAsDailyRecurrence(
      DailyRecurrence.fromMap(map),
    ),
    'Monthly' => ScheduleRecurrencesUnionAsMonthlyRecurrence(
      MonthlyRecurrence.fromMap(map),
    ),
    'Weekly' => ScheduleRecurrencesUnionAsWeeklyRecurrence(
      WeeklyRecurrence.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ScheduleRecurrencesUnion discriminator',
    ),
  };
}

final class const ScheduleRecurrencesUnionAsDailyRecurrence(
  final DailyRecurrence value,
) extends ScheduleRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {'recurrenceType': 'Daily', ...value.toMap()};
}

final class const ScheduleRecurrencesUnionAsMonthlyRecurrence(
  final MonthlyRecurrence value,
) extends ScheduleRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'recurrenceType': 'Monthly',
    ...value.toMap(),
  };
}

final class const ScheduleRecurrencesUnionAsWeeklyRecurrence(
  final WeeklyRecurrence value,
) extends ScheduleRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'recurrenceType': 'Weekly',
    ...value.toMap(),
  };
}
