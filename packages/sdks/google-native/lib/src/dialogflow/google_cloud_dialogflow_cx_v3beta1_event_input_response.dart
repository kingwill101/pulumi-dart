// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the event to trigger.
class const GoogleCloudDialogflowCxV3beta1EventInputResponse({
  /// Name of the event.
  required final pulumi.Input<String> event,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'event': event};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(event: pulumi.decodeInput(map['event'], pulumi.decodeString));
  }
}
