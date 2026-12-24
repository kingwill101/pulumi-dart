// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence_daily_setting.dart';
import 'contacts_rotation_recurrence_monthly_setting.dart';
import 'contacts_rotation_recurrence_shift_coverage.dart';
import 'contacts_rotation_recurrence_weekly_setting.dart';

class const ContactsRotationRecurrence({
  final pulumi.Input<List<ContactsRotationRecurrenceDailySetting>?>?
  dailySettings,

  /// (Optional) Information about on-call rotations that recur monthly. See Monthly Settings for more details.
  final pulumi.Input<List<ContactsRotationRecurrenceMonthlySetting>?>?
  monthlySettings,

  /// (Required) The number of contacts, or shift team members designated to be on call concurrently during a shift.
  required final pulumi.Input<int> numberOfOnCalls,

  /// (Required) The number of days, weeks, or months a single rotation lasts.
  required final pulumi.Input<int> recurrenceMultiplier,

  /// (Optional) Information about the days of the week that the on-call rotation coverage includes. See Shift Coverages for more details.
  final pulumi.Input<List<ContactsRotationRecurrenceShiftCoverage>?>?
  shiftCoverages,

  /// (Optional) Information about on-call rotations that recur weekly. See Weekly Settings for more details.
  final pulumi.Input<List<ContactsRotationRecurrenceWeeklySetting>?>?
  weeklySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactsRotationRecurrenceDailySetting>,
            List<Map<String, dynamic>>
          >(
            dailySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ContactsRotationRecurrenceDailySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monthlySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactsRotationRecurrenceMonthlySetting>,
            List<Map<String, dynamic>>
          >(
            monthlySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ContactsRotationRecurrenceMonthlySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberOfOnCalls': numberOfOnCalls,
      'recurrenceMultiplier': recurrenceMultiplier,
      'shiftCoverages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactsRotationRecurrenceShiftCoverage>,
            List<Map<String, dynamic>>
          >(
            shiftCoverages,
            (value) =>
                pulumi.Input.encodeList<
                  ContactsRotationRecurrenceShiftCoverage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactsRotationRecurrenceWeeklySetting>,
            List<Map<String, dynamic>>
          >(
            weeklySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ContactsRotationRecurrenceWeeklySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySettings: pulumi.decodeOptionalInput(
        map['dailySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactsRotationRecurrenceDailySetting.fromMap,
        ),
      ),
      monthlySettings: pulumi.decodeOptionalInput(
        map['monthlySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactsRotationRecurrenceMonthlySetting.fromMap,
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
      shiftCoverages: pulumi.decodeOptionalInput(
        map['shiftCoverages'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactsRotationRecurrenceShiftCoverage.fromMap,
        ),
      ),
      weeklySettings: pulumi.decodeOptionalInput(
        map['weeklySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactsRotationRecurrenceWeeklySetting.fromMap,
        ),
      ),
    );
  }
}
