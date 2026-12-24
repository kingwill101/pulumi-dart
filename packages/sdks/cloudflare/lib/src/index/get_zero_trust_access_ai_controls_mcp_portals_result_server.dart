// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_auth_config_summary.dart';
import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_error_details.dart';
import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_updated_prompt.dart';
import 'get_zero_trust_access_ai_controls_mcp_portals_result_server_updated_tool.dart';

class const GetZeroTrustAccessAiControlsMcpPortalsResultServer({
  /// Safe subset of auth*credentials surfaced to the dashboard. Includes auth*mode (dcr|manual), has*client*secret, client*secret*version, and the OAuth endpoints + client*id for manual servers. Never includes the secret value.
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummary
  >
  authConfigSummary,

  /// Authentication method used to connect to the upstream MCP server.
  /// Available values: "oauth", "bearer", "unauthenticated".
  required final pulumi.Input<String> authType,

  /// Whether administrative authentication is required before capabilities can be synced. Manual OAuth is user-managed and has no administrative authentication flow.
  /// Available values: "notRequired", "required", "connected", "stale", "manual".
  required final pulumi.Input<String> authenticationStatus,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> createdBy,

  /// Hide this server's tools and prompts by default. To expose specific capabilities, set enabled: true for them in updated*tools or updated*prompts.
  required final pulumi.Input<bool> defaultDisabled,

  /// Optional description of the MCP server.
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> error,
  required final pulumi.Input<
    GetZeroTrustAccessAiControlsMcpPortalsResultServerErrorDetails
  >
  errorDetails,

  /// URL of the upstream MCP endpoint.
  required final pulumi.Input<String> hostname,

  /// Unique identifier for the MCP server.
  required final pulumi.Input<String> id,

  /// When true, per-user authorization uses the shared Cloudflare callback URL as the 'redirect*uri' instead of the portal callback URL. The default is false. Set 'is*shared*oauth*callback_enabled' to true to enable the shared Cloudflare callback URL for this MCP server.
  required final pulumi.Input<bool> isSharedOauthCallbackEnabled,
  required final pulumi.Input<String> lastSuccessfulSync,
  required final pulumi.Input<String> lastSynced,
  required final pulumi.Input<String> modifiedAt,
  required final pulumi.Input<String> modifiedBy,

  /// Display name for the MCP server.
  required final pulumi.Input<String> name,
  required final pulumi.Input<bool> onBehalf,
  required final pulumi.Input<List<Map<String, String>>> prompts,

  /// Timestamp of the most recent successful admin OAuth registration.
  required final pulumi.Input<String> registeredAt,

  /// Route outbound traffic to this MCP server through Zero Trust Secure Web Gateway.
  required final pulumi.Input<bool> secureWebGateway,

  /// Unique identifier for the MCP server.
  required final pulumi.Input<String> serverId,

  /// Current sync state of the server
  /// Available values: "waiting", "ready", "stale", "error".
  required final pulumi.Input<String> status,
  required final pulumi.Input<List<Map<String, String>>> tools,
  required final pulumi.Input<
    List<GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt>
  >
  updatedPrompts,
  required final pulumi.Input<
    List<GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedTool>
  >
  updatedTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfigSummary':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummary,
            Map<String, dynamic>
          >(authConfigSummary, (value) => value.toMap()),
      'authType': authType,
      'authenticationStatus': authenticationStatus,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'defaultDisabled': defaultDisabled,
      'description': description,
      'error': error,
      'errorDetails':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessAiControlsMcpPortalsResultServerErrorDetails,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'hostname': hostname,
      'id': id,
      'isSharedOauthCallbackEnabled': isSharedOauthCallbackEnabled,
      'lastSuccessfulSync': lastSuccessfulSync,
      'lastSynced': lastSynced,
      'modifiedAt': modifiedAt,
      'modifiedBy': modifiedBy,
      'name': name,
      'onBehalf': onBehalf,
      'prompts': prompts,
      'registeredAt': registeredAt,
      'secureWebGateway': secureWebGateway,
      'serverId': serverId,
      'status': status,
      'tools': tools,
      'updatedPrompts':
          pulumi.Input.mapInputValue<
            List<
              GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt
            >,
            List<Map<String, dynamic>>
          >(
            updatedPrompts,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedTools':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedTool>,
            List<Map<String, dynamic>>
          >(
            updatedTools,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfigSummary: pulumi.decodeObjectInput(
        map['authConfigSummary'],
        GetZeroTrustAccessAiControlsMcpPortalsResultServerAuthConfigSummary
            .fromMap,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      authenticationStatus: pulumi.decodeInput(
        map['authenticationStatus'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      defaultDisabled: pulumi.decodeInput(
        map['defaultDisabled'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        GetZeroTrustAccessAiControlsMcpPortalsResultServerErrorDetails.fromMap,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isSharedOauthCallbackEnabled: pulumi.decodeInput(
        map['isSharedOauthCallbackEnabled'],
        pulumi.decodeBool,
      ),
      lastSuccessfulSync: pulumi.decodeInput(
        map['lastSuccessfulSync'],
        pulumi.decodeString,
      ),
      lastSynced: pulumi.decodeInput(map['lastSynced'], pulumi.decodeString),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeInput(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onBehalf: pulumi.decodeInput(map['onBehalf'], pulumi.decodeBool),
      prompts: pulumi.decodeInput(
        map['prompts'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      registeredAt: pulumi.decodeInput(
        map['registeredAt'],
        pulumi.decodeString,
      ),
      secureWebGateway: pulumi.decodeInput(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tools: pulumi.decodeInput(
        map['tools'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      updatedPrompts: pulumi.decodeInput(
        map['updatedPrompts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt
              .fromMap,
        ),
      ),
      updatedTools: pulumi.decodeInput(
        map['updatedTools'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedTool.fromMap,
        ),
      ),
    );
  }
}
