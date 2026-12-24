// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_tool_config_agentcore_gateway_outbound_auth_oauth.dart';

class const AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuth({
  /// Whether to use AWS IAM authentication. Must be `true` if set.
  final pulumi.Input<bool?>? awsIam,

  /// Whether to disable authentication. Must be `true` if set.
  final pulumi.Input<bool?>? none,

  /// OAuth credential provider configuration. See `oauth` Block below.
  final pulumi.Input<
    AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuthOauth?
  >?
  oauth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIam': ?awsIam,
      'none': ?none,
      'oauth':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuthOauth,
            Map<String, dynamic>
          >(oauth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIam: pulumi.decodeOptionalInput(map['awsIam'], pulumi.decodeBool),
      none: pulumi.decodeOptionalInput(map['none'], pulumi.decodeBool),
      oauth: pulumi.decodeOptionalObjectInput(
        map['oauth'],
        AgentcoreHarnessToolConfigAgentcoreGatewayOutboundAuthOauth.fromMap,
      ),
    );
  }
}
