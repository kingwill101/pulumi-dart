// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_portal_server_updated_prompt.dart';
import 'zero_trust_access_ai_controls_mcp_portal_server_updated_tool.dart';

class const ZeroTrustAccessAiControlsMcpPortalServer({
  /// Disable this server by default for clients connecting through the portal.
  final pulumi.Input<bool?>? defaultDisabled,

  /// Use end-user OAuth credentials when connecting this server to the portal.
  final pulumi.Input<bool?>? onBehalf,

  /// Unique identifier for the MCP server.
  required final pulumi.Input<String> serverId,

  /// Portal-specific prompt overrides.
  final pulumi.Input<
    List<ZeroTrustAccessAiControlsMcpPortalServerUpdatedPrompt>?
  >?
  updatedPrompts,

  /// Portal-specific tool overrides.
  final pulumi.Input<
    List<ZeroTrustAccessAiControlsMcpPortalServerUpdatedTool>?
  >?
  updatedTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDisabled': ?defaultDisabled,
      'onBehalf': ?onBehalf,
      'serverId': serverId,
      'updatedPrompts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessAiControlsMcpPortalServerUpdatedPrompt>,
            List<Map<String, dynamic>>
          >(
            updatedPrompts,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessAiControlsMcpPortalServerUpdatedPrompt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedTools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessAiControlsMcpPortalServerUpdatedTool>,
            List<Map<String, dynamic>>
          >(
            updatedTools,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessAiControlsMcpPortalServerUpdatedTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDisabled: pulumi.decodeOptionalInput(
        map['defaultDisabled'],
        pulumi.decodeBool,
      ),
      onBehalf: pulumi.decodeOptionalInput(map['onBehalf'], pulumi.decodeBool),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      updatedPrompts: pulumi.decodeOptionalInput(
        map['updatedPrompts'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessAiControlsMcpPortalServerUpdatedPrompt.fromMap,
        ),
      ),
      updatedTools: pulumi.decodeOptionalInput(
        map['updatedTools'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessAiControlsMcpPortalServerUpdatedTool.fromMap,
        ),
      ),
    );
  }
}
