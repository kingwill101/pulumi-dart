// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentExtensionsAllowList({
  /// Publisher of the extension.
  required final pulumi.Input<String> publisher,

  /// The identity type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publisher': publisher, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
