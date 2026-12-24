// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status from the extension.
class ExtensionStatusResponse {
  /// Status code provided by the Extension
  final pulumi.Input<String?>? code;

  /// Short description of status of the extension.
  final pulumi.Input<String?>? displayStatus;

  /// Level of the status.
  final pulumi.Input<String?>? level;

  /// Detailed message of the status from the Extension.
  final pulumi.Input<String?>? message;

  /// DateLiteral (per ISO8601) noting the time of installation status.
  final pulumi.Input<String?>? time;

  /// Creates a new [ExtensionStatusResponse].
  /// [code] Status code provided by the Extension
  /// [displayStatus] Short description of status of the extension.
  /// [level] Level of the status.
  /// [message] Detailed message of the status from the Extension.
  /// [time] DateLiteral (per ISO8601) noting the time of installation status.
  new({
    this.code,
    this.displayStatus,
    pulumi.Input<String?>? level,
    this.message,
    this.time,
  }) : level = level ?? pulumi.Input.fromValue('Information');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'displayStatus': ?displayStatus,
      'level': ?level,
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
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
