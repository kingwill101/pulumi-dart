// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNotificationChannelFilter({
  /// Events to receive notifications for.
  required final pulumi.Input<List<String>> messageTypes,

  /// Severity levels to receive notifications for.
  required final pulumi.Input<List<String>> severities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageTypes': messageTypes,
      'severities': severities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageTypes: pulumi.decodeInput(
        map['messageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severities: pulumi.decodeInput(
        map['severities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
