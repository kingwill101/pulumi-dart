// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeLifecycleConfiguration({
  /// Timeout in seconds for idle runtime sessions.
  required final pulumi.Input<int> idleRuntimeSessionTimeout,

  /// Maximum lifetime for the instance in seconds.
  required final pulumi.Input<int> maxLifetime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleRuntimeSessionTimeout': idleRuntimeSessionTimeout,
      'maxLifetime': maxLifetime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleRuntimeSessionTimeout: pulumi.decodeInput(
        map['idleRuntimeSessionTimeout'],
        pulumi.decodeInt,
      ),
      maxLifetime: pulumi.decodeInput(map['maxLifetime'], pulumi.decodeInt),
    );
  }
}
