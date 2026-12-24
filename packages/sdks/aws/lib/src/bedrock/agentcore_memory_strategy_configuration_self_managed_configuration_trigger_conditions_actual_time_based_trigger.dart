// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTimeBasedTrigger({
  /// Idle session timeout (seconds) that triggers memory processing. Accepts values from `10` to `3000`.
  required final pulumi.Input<int> idleSessionTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idleSessionTimeout': idleSessionTimeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleSessionTimeout: pulumi.decodeInput(
        map['idleSessionTimeout'],
        pulumi.decodeInt,
      ),
    );
  }
}
