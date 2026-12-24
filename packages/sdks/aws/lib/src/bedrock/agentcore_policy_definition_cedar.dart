// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcorePolicyDefinitionCedar({
  /// Cedar policy statement.
  required final pulumi.Input<String> statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'statement': statement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statement: pulumi.decodeInput(map['statement'], pulumi.decodeString),
    );
  }
}
