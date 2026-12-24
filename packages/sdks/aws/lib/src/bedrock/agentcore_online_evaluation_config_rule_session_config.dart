// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOnlineEvaluationConfigRuleSessionConfig({
  /// Minutes of inactivity after which a session is considered complete. Between 1 and 60.
  required final pulumi.Input<int> sessionTimeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sessionTimeoutMinutes': sessionTimeoutMinutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sessionTimeoutMinutes: pulumi.decodeInput(
        map['sessionTimeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
