// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Active message associated with project
class const StatusMessageResponse({
  /// Service-defined message code.
  required final pulumi.Input<String> code,

  /// Time in UTC at which the message was created.
  required final pulumi.Input<String> createdDateTime,

  /// Severity level of message.
  required final pulumi.Input<String> level,

  /// A human-readable representation of the message code.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'createdDateTime': createdDateTime,
      'level': level,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      createdDateTime: pulumi.decodeInput(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
