// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleSystem({
  /// Name of the system that manages the rule.
  required final pulumi.Input<String> managedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedBy': managedBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedBy: pulumi.decodeInput(map['managedBy'], pulumi.decodeString),
    );
  }
}
