// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_scheduled_action_scheduled_action_args_doc}
/// The set of arguments for ScheduledAction.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_scheduled_action_scheduled_action_args_doc}
class const ScheduledActionArgs({
  /// UTC day on which cost analysis data will be emailed. Must be between `1` and `31`. This property is applicable when `frequency` is `Monthly`.
  final pulumi.Input<int?>? dayOfMonth,

  /// Specifies a list of day names on which cost analysis data will be emailed. This property is applicable when frequency is `Weekly` or `Monthly`. Possible values are `Friday`, `Monday`, `Saturday`, `Sunday`, `Thursday`, `Tuesday` and `Wednesday`.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// User visible input name of the Cost Management Scheduled Action.
  required final pulumi.Input<String> displayName,

  /// Email address of the point of contact that should get the unsubscribe requests of Scheduled Action notification emails.
  required final pulumi.Input<String> emailAddressSender,

  /// Specifies a list of email addresses that will receive the Scheduled Action.
  required final pulumi.Input<List<String>> emailAddresses,

  /// Subject of the email. Length is limited to 50 characters.
  required final pulumi.Input<String> emailSubject,

  /// The end date and time of the Scheduled Action (UTC).
  required final pulumi.Input<String> endDate,

  /// Frequency of the schedule. Possible values are `Daily`, `Monthly` and `Weekly`. Value `Monthly` requires either `weeksOfMonth` and `daysOfWeek` or `dayOfMonth` to be specified. Value `Weekly` requires `daysOfWeek` to be specified.
  required final pulumi.Input<String> frequency,

  /// UTC time at which cost analysis data will be emailed. Must be between `0` and `23`.
  final pulumi.Input<int?>? hourOfDay,

  /// Message to be added in the email. Length is limited to 250 characters.
  final pulumi.Input<String?>? message,

  /// The name which should be used for this Azure Cost Management Scheduled Action. Changing this forces a new Azure Cost Management Scheduled Action to be created.
  final pulumi.Input<String?>? name,

  /// The start date and time of the Scheduled Action (UTC).
  required final pulumi.Input<String> startDate,

  /// The ID of the Cost Management View that is used by the Scheduled Action. Changing this forces a new resource to be created.
  required final pulumi.Input<String> viewId,

  /// Specifies a list of weeks in which cost analysis data will be emailed. This property is applicable when `frequency` is `Monthly` and used in combination with `daysOfWeek`. Possible values are `First`, `Fourth`, `Last`, `Second` and `Third`.
  final pulumi.Input<List<String>?>? weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': ?dayOfMonth,
      'daysOfWeeks': ?daysOfWeeks,
      'displayName': displayName,
      'emailAddressSender': emailAddressSender,
      'emailAddresses': emailAddresses,
      'emailSubject': emailSubject,
      'endDate': endDate,
      'frequency': frequency,
      'hourOfDay': ?hourOfDay,
      'message': ?message,
      'name': ?name,
      'startDate': startDate,
      'viewId': viewId,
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      emailAddressSender: pulumi.decodeInput(
        map['emailAddressSender'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailSubject: pulumi.decodeInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hourOfDay: pulumi.decodeOptionalInput(map['hourOfDay'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeOptionalInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
