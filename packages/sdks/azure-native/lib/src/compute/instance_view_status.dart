// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_level_types.dart';

/// Instance view status.
class const InstanceViewStatus({
  /// The status code.
  final pulumi.Input<String?>? code,

  /// The short localizable label for the status.
  final pulumi.Input<String?>? displayStatus,

  /// The level code.
  final pulumi.Input<StatusLevelTypes?>? level,

  /// The detailed status message, including for alerts and error messages.
  final pulumi.Input<String?>? message,

  /// The time of the status.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'displayStatus': ?displayStatus,
      'level': ?pulumi.Input.mapOptionalInputValue<StatusLevelTypes, String>(
        level,
        (value) => value.wireValue,
      ),
      'message': ?message,
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      displayStatus: pulumi.decodeOptionalInput(
        map['displayStatus'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeEnumOptionalInput(
        map['level'],
        StatusLevelTypes.fromValue,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
