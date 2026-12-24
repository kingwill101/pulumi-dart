// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_tool_config_agentcore_gateway_outbound_auth.dart';

class const AgentcoreHarnessToolConfigAgentcoreGateway({
  /// ARN of the AgentCore gateway resource.
  required final pulumi.Input<String> gatewayArn,

  /// Outbound authentication configuration. See `outboundAuth` Block below.
  final pulumi.Input<AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuth?>?
  outboundAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayArn': gatewayArn,
      'outboundAuth':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuth,
            Map<String, dynamic>
          >(outboundAuth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      outboundAuth: pulumi.decodeOptionalObjectInput(
        map['outboundAuth'],
        AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuth.fromMap,
      ),
    );
  }
}
