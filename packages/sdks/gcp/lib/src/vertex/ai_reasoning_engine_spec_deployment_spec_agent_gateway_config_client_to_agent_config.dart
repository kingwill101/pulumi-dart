// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig({
  /// Required. The resource name of the Agent Gateway to use for inbound traffic.
  required final pulumi.Input<String> agentGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agentGateway': agentGateway};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGateway: pulumi.decodeInput(
        map['agentGateway'],
        pulumi.decodeString,
      ),
    );
  }
}
