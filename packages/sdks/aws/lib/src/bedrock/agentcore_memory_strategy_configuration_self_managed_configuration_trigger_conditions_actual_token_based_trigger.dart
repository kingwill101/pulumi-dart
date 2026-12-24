// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTokenBasedTrigger({
  /// Number of tokens that trigger memory processing. Accepts values from `100` to `500000`.
  required final pulumi.Input<int> tokenCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tokenCount': tokenCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tokenCount: pulumi.decodeInput(map['tokenCount'], pulumi.decodeInt),
    );
  }
}
