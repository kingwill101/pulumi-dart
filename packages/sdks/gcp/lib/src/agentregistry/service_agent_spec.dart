// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAgentSpec({
  /// The content of the Agent spec in the JSON format. This payload is validated against the schema for the specified type.
  final pulumi.Input<String?>? content,

  /// The type of the Agent spec content.
  /// Possible values are: `NO_SPEC`, `A2A_AGENT_CARD`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
