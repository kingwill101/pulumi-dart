// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instance view status.
class const MachineExtensionInstanceViewResponseStatus({
  /// The status code.
  required final pulumi.Input<String> code,

  /// The short localizable label for the status.
  required final pulumi.Input<String> displayStatus,

  /// The level code.
  required final pulumi.Input<String> level,

  /// The detailed status message, including for alerts and error messages.
  required final pulumi.Input<String> message,

  /// The time of the status.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'displayStatus': displayStatus,
      'level': level,
      'message': message,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      displayStatus: pulumi.decodeInput(
        map['displayStatus'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
