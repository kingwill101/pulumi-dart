import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_recurrence_response.dart';
import 'monthly_recurrence_response.dart';
import 'weekly_recurrence_response.dart';

/// Scheduling configuration for a given alert processing rule.
class const ScheduleResponse({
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
  pulumi.Output<List<ScheduleResponseRecurrencesUnion>?>?
  get recurrencesValue =>
      recurrences?.toOutput().apply<List<ScheduleResponseRecurrencesUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<ScheduleResponseRecurrencesUnion>>(
              value,
              (items) => pulumi.decodeList<ScheduleResponseRecurrencesUnion>(
                items,
                ScheduleResponseRecurrencesUnion.fromValue,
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
sealed class ScheduleResponseRecurrencesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScheduleResponseRecurrencesUnion item => item,
    DailyRecurrenceResponse item =>
      ScheduleResponseRecurrencesUnionAsDailyRecurrenceResponse(item),
    MonthlyRecurrenceResponse item =>
      ScheduleResponseRecurrencesUnionAsMonthlyRecurrenceResponse(item),
    WeeklyRecurrenceResponse item =>
      ScheduleResponseRecurrencesUnionAsWeeklyRecurrenceResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ScheduleResponseRecurrencesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScheduleResponseRecurrencesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['recurrenceType']) {
    'Daily' => ScheduleResponseRecurrencesUnionAsDailyRecurrenceResponse(
      DailyRecurrenceResponse.fromMap(map),
    ),
    'Monthly' => ScheduleResponseRecurrencesUnionAsMonthlyRecurrenceResponse(
      MonthlyRecurrenceResponse.fromMap(map),
    ),
    'Weekly' => ScheduleResponseRecurrencesUnionAsWeeklyRecurrenceResponse(
      WeeklyRecurrenceResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ScheduleResponseRecurrencesUnion discriminator',
    ),
  };
}

final class const ScheduleResponseRecurrencesUnionAsDailyRecurrenceResponse(
  final DailyRecurrenceResponse value,
) extends ScheduleResponseRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {'recurrenceType': 'Daily', ...value.toMap()};
}

final class const ScheduleResponseRecurrencesUnionAsMonthlyRecurrenceResponse(
  final MonthlyRecurrenceResponse value,
) extends ScheduleResponseRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'recurrenceType': 'Monthly',
    ...value.toMap(),
  };
}

final class const ScheduleResponseRecurrencesUnionAsWeeklyRecurrenceResponse(
  final WeeklyRecurrenceResponse value,
) extends ScheduleResponseRecurrencesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'recurrenceType': 'Weekly',
    ...value.toMap(),
  };
}
