// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualMessageBasedTrigger({
  /// Number of messages that trigger memory processing. Accepts values from `1` to `50`.
  required final pulumi.Input<int> messageCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageCount': messageCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageCount: pulumi.decodeInput(map['messageCount'], pulumi.decodeInt),
    );
  }
}
