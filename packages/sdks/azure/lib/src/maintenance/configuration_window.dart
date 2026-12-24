// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationWindow({
  /// The duration of the maintenance window in HH:mm format.
  final pulumi.Input<String?>? duration,

  /// Effective expiration date of the maintenance window in YYYY-MM-DD hh:mm format.
  final pulumi.Input<String?>? expirationDateTime,

  /// The rate at which a maintenance window is expected to recur. The rate can be expressed as daily, weekly, or monthly schedules.
  final pulumi.Input<String?>? recurEvery,

  /// Effective start date of the maintenance window in YYYY-MM-DD hh:mm format.
  required final pulumi.Input<String> startDateTime,

  /// The time zone for the maintenance window. A list of timezones can be obtained by executing [System.TimeZoneInfo]::GetSystemTimeZones() in PowerShell.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'expirationDateTime': ?expirationDateTime,
      'recurEvery': ?recurEvery,
      'startDateTime': startDateTime,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      expirationDateTime: pulumi.decodeOptionalInput(
        map['expirationDateTime'],
        pulumi.decodeString,
      ),
      recurEvery: pulumi.decodeOptionalInput(
        map['recurEvery'],
        pulumi.decodeString,
      ),
      startDateTime: pulumi.decodeInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
