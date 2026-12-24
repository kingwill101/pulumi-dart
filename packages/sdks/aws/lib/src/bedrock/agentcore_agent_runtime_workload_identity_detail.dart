// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeWorkloadIdentityDetail({
  /// ARN of the workload identity.
  required final pulumi.Input<String> workloadIdentityArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workloadIdentityArn': workloadIdentityArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workloadIdentityArn: pulumi.decodeInput(
        map['workloadIdentityArn'],
        pulumi.decodeString,
      ),
    );
  }
}
