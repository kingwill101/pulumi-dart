// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllowedUnauthorizedActionsExtensionResponse({
  /// The action.
  final pulumi.Input<String?>? action,

  /// The intent.
  final pulumi.Input<String?>? intent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'intent': ?intent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      intent: pulumi.decodeOptionalInput(map['intent'], pulumi.decodeString),
    );
  }
}
