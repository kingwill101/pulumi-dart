// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ScheduledAction resources.
class const ScheduledActionState({
  /// UTC day on which cost analysis data will be emailed. Must be between `1` and `31`. This property is applicable when `frequency` is `Monthly`.
  final pulumi.Input<int?>? dayOfMonth,

  /// Specifies a list of day names on which cost analysis data will be emailed. This property is applicable when frequency is `Weekly` or `Monthly`. Possible values are `Friday`, `Monday`, `Saturday`, `Sunday`, `Thursday`, `Tuesday` and `Wednesday`.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// User visible input name of the Cost Management Scheduled Action.
  final pulumi.Input<String?>? displayName,

  /// Email address of the point of contact that should get the unsubscribe requests of Scheduled Action notification emails.
  final pulumi.Input<String?>? emailAddressSender,

  /// Specifies a list of email addresses that will receive the Scheduled Action.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Subject of the email. Length is limited to 50 characters.
  final pulumi.Input<String?>? emailSubject,

  /// The end date and time of the Scheduled Action (UTC).
  final pulumi.Input<String?>? endDate,

  /// Frequency of the schedule. Possible values are `Daily`, `Monthly` and `Weekly`. Value `Monthly` requires either `weeksOfMonth` and `daysOfWeek` or `dayOfMonth` to be specified. Value `Weekly` requires `daysOfWeek` to be specified.
  final pulumi.Input<String?>? frequency,

  /// UTC time at which cost analysis data will be emailed. Must be between `0` and `23`.
  final pulumi.Input<int?>? hourOfDay,

  /// Message to be added in the email. Length is limited to 250 characters.
  final pulumi.Input<String?>? message,

  /// The name which should be used for this Azure Cost Management Scheduled Action. Changing this forces a new Azure Cost Management Scheduled Action to be created.
  final pulumi.Input<String?>? name,

  /// The start date and time of the Scheduled Action (UTC).
  final pulumi.Input<String?>? startDate,

  /// The ID of the Cost Management View that is used by the Scheduled Action. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? viewId,

  /// Specifies a list of weeks in which cost analysis data will be emailed. This property is applicable when `frequency` is `Monthly` and used in combination with `daysOfWeek`. Possible values are `First`, `Fourth`, `Last`, `Second` and `Third`.
  final pulumi.Input<List<String>?>? weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': ?dayOfMonth,
      'daysOfWeeks': ?daysOfWeeks,
      'displayName': ?displayName,
      'emailAddressSender': ?emailAddressSender,
      'emailAddresses': ?emailAddresses,
      'emailSubject': ?emailSubject,
      'endDate': ?endDate,
      'frequency': ?frequency,
      'hourOfDay': ?hourOfDay,
      'message': ?message,
      'name': ?name,
      'startDate': ?startDate,
      'viewId': ?viewId,
      'weeksOfMonths': ?weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeOptionalInput(
        map['dayOfMonth'],
        pulumi.decodeInt,
      ),
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailAddressSender: pulumi.decodeOptionalInput(
        map['emailAddressSender'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      hourOfDay: pulumi.decodeOptionalInput(map['hourOfDay'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      viewId: pulumi.decodeOptionalInput(map['viewId'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeOptionalInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
