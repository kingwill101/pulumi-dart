// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionConnectionConfigurationConditional({
  /// List of conditions. See `definition.node.configuration.condition.condition` Block for details.
  required final pulumi.Input<String> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'condition': condition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
    );
  }
}
