// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentMemoryConfigurationSessionSummaryConfiguration({
  /// Maximum number of recent session summaries to include in the agent's prompt context.
  required final pulumi.Input<int> maxRecentSessions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRecentSessions': maxRecentSessions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRecentSessions: pulumi.decodeInput(
        map['maxRecentSessions'],
        pulumi.decodeInt,
      ),
    );
  }
}
