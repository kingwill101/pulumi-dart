// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleActionRouteToTargetStaticRoute({
  /// Name of the gateway target this variant points to.
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetName': targetName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
