// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfigurationHostingEnvironment({
  /// ARN of the hosting environment.
  required final pulumi.Input<String> arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(arn: pulumi.decodeInput(map['arn'], pulumi.decodeString));
  }
}
