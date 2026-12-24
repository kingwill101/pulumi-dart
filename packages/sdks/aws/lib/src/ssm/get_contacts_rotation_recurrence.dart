// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence_daily_setting.dart';
import 'get_contacts_rotation_recurrence_monthly_setting.dart';
import 'get_contacts_rotation_recurrence_shift_coverage.dart';
import 'get_contacts_rotation_recurrence_weekly_setting.dart';

class const GetContactsRotationRecurrence({
  required final pulumi.Input<List<GetContactsRotationRecurrenceDailySetting>>
  dailySettings,
  required final pulumi.Input<List<GetContactsRotationRecurrenceMonthlySetting>>
  monthlySettings,
  required final pulumi.Input<int> numberOfOnCalls,
  required final pulumi.Input<int> recurrenceMultiplier,
  required final pulumi.Input<List<GetContactsRotationRecurrenceShiftCoverage>>
  shiftCoverages,
  required final pulumi.Input<List<GetContactsRotationRecurrenceWeeklySetting>>
  weeklySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySettings':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceDailySetting>,
            List<Map<String, dynamic>>
          >(
            dailySettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceDailySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monthlySettings':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceMonthlySetting>,
            List<Map<String, dynamic>>
          >(
            monthlySettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceMonthlySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberOfOnCalls': numberOfOnCalls,
      'recurrenceMultiplier': recurrenceMultiplier,
      'shiftCoverages':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceShiftCoverage>,
            List<Map<String, dynamic>>
          >(
            shiftCoverages,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceShiftCoverage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklySettings':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceWeeklySetting>,
            List<Map<String, dynamic>>
          >(
            weeklySettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceWeeklySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySettings: pulumi.decodeInput(
        map['dailySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceDailySetting.fromMap,
        ),
      ),
      monthlySettings: pulumi.decodeInput(
        map['monthlySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceMonthlySetting.fromMap,
        ),
      ),
      numberOfOnCalls: pulumi.decodeInput(
        map['numberOfOnCalls'],
        pulumi.decodeInt,
      ),
      recurrenceMultiplier: pulumi.decodeInput(
        map['recurrenceMultiplier'],
        pulumi.decodeInt,
      ),
      shiftCoverages: pulumi.decodeInput(
        map['shiftCoverages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceShiftCoverage.fromMap,
        ),
      ),
      weeklySettings: pulumi.decodeInput(
        map['weeklySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceWeeklySetting.fromMap,
        ),
      ),
    );
  }
}
