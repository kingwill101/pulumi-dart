// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes string and array limits when writing to logs. When a limit is exceeded the *shortener_type* describes how to shorten the field. next_id: 6
class const EnterpriseCrmLoggingGwsFieldLimitsResponse({
  required final pulumi.Input<String> logAction,

  /// To which type(s) of logs the limits apply.
  required final pulumi.Input<List<String>> logType,

  /// maximum array size. If the array exceds this size, the field (list) is truncated.
  required final pulumi.Input<int> maxArraySize,

  /// maximum string length. If the field exceeds this amount the field is shortened.
  required final pulumi.Input<int> maxStringLength,
  required final pulumi.Input<String> shortenerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAction': logAction,
      'logType': logType,
      'maxArraySize': maxArraySize,
      'maxStringLength': maxStringLength,
      'shortenerType': shortenerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAction: pulumi.decodeInput(map['logAction'], pulumi.decodeString),
      logType: pulumi.decodeInput(
        map['logType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxArraySize: pulumi.decodeInput(map['maxArraySize'], pulumi.decodeInt),
      maxStringLength: pulumi.decodeInput(
        map['maxStringLength'],
        pulumi.decodeInt,
      ),
      shortenerType: pulumi.decodeInput(
        map['shortenerType'],
        pulumi.decodeString,
      ),
    );
  }
}
