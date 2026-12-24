// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayRuleConditionMatchPaths({
  /// Between 1 and 100 principal entry blocks.
  required final pulumi.Input<List<String>> anyOfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'anyOfs': anyOfs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyOfs: pulumi.decodeInput(
        map['anyOfs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
