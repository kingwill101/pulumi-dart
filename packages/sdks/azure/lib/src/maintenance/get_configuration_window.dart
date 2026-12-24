// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationWindow({
  /// The duration of the maintenance window.
  required final pulumi.Input<String> duration,

  /// Effective expiration date of the maintenance window.
  required final pulumi.Input<String> expirationDateTime,

  /// The rate at which a maintenance window is expected to recur.
  required final pulumi.Input<String> recurEvery,

  /// Effective start date of the maintenance window.
  required final pulumi.Input<String> startDateTime,

  /// The time zone for the maintenance window.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'expirationDateTime': expirationDateTime,
      'recurEvery': recurEvery,
      'startDateTime': startDateTime,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      expirationDateTime: pulumi.decodeInput(
        map['expirationDateTime'],
        pulumi.decodeString,
      ),
      recurEvery: pulumi.decodeInput(map['recurEvery'], pulumi.decodeString),
      startDateTime: pulumi.decodeInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
