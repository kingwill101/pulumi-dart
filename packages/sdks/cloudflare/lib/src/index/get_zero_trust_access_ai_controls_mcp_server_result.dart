// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_server_auth_config_summary.dart';
import 'get_zero_trust_access_ai_controls_mcp_server_error_details.dart';
import 'get_zero_trust_access_ai_controls_mcp_server_filter.dart';
import 'get_zero_trust_access_ai_controls_mcp_server_updated_prompt.dart';
import 'get_zero_trust_access_ai_controls_mcp_server_updated_tool.dart';

/// Result data returned by getZeroTrustAccessAiControlsMcpServer.
class const GetZeroTrustAccessAiControlsMcpServerResult({
  final String? accountId,

  /// Safe subset of auth*credentials surfaced to the dashboard. Includes auth*mode (dcr|manual), has*client*secret, client*secret*version, and the OAuth endpoints + client*id for manual servers. Never includes the secret value.
  final GetZeroTrustAccessAiControlsMcpServerAuthConfigSummary?
  authConfigSummary,

  /// Authentication method used to connect to the upstream MCP server.
  /// Available values: "oauth", "bearer", "unauthenticated".
  final String? authType,

  /// Whether administrative authentication is required before capabilities can be synced. Manual OAuth is user-managed and has no administrative authentication flow.
  /// Available values: "notRequired", "required", "connected", "stale", "manual".
  final String? authenticationStatus,
  final String? createdAt,
  final String? createdBy,

  /// Optional description of the MCP server.
  final String? description,
  final String? error,
  final GetZeroTrustAccessAiControlsMcpServerErrorDetails? errorDetails,
  final GetZeroTrustAccessAiControlsMcpServerFilter? filter,

  /// URL of the upstream MCP endpoint.
  final String? hostname,

  /// Unique identifier for the MCP server.
  final String? id,

  /// When true, per-user authorization uses the shared Cloudflare callback URL as the 'redirect*uri' instead of the portal callback URL. The default is false. Set 'is*shared*oauth*callback_enabled' to true to enable the shared Cloudflare callback URL for this MCP server.
  final bool? isSharedOauthCallbackEnabled,
  final String? lastSuccessfulSync,
  final String? lastSynced,
  final String? modifiedAt,
  final String? modifiedBy,

  /// Display name for the MCP server.
  final String? name,
  final List<Map<String, String>>? prompts,

  /// Timestamp of the most recent successful admin OAuth registration.
  final String? registeredAt,

  /// Route outbound traffic to this MCP server through Zero Trust Secure Web Gateway.
  final bool? secureWebGateway,

  /// Current sync state of the server
  /// Available values: "waiting", "ready", "stale", "error".
  final String? status,
  final List<Map<String, String>>? tools,

  /// Server-wide prompt capability overrides.
  final List<GetZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?
  updatedPrompts,

  /// Server-wide tool capability overrides.
  final List<GetZeroTrustAccessAiControlsMcpServerUpdatedTool>? updatedTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'authConfigSummary': ?authConfigSummary?.toMap(),
      'authType': ?authType,
      'authenticationStatus': ?authenticationStatus,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'error': ?error,
      'errorDetails': ?errorDetails?.toMap(),
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'id': ?id,
      'isSharedOauthCallbackEnabled': ?isSharedOauthCallbackEnabled,
      'lastSuccessfulSync': ?lastSuccessfulSync,
      'lastSynced': ?lastSynced,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
      'prompts': ?prompts,
      'registeredAt': ?registeredAt,
      'secureWebGateway': ?secureWebGateway,
      'status': ?status,
      'tools': ?tools,
      'updatedPrompts': ?switch (updatedPrompts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessAiControlsMcpServerUpdatedPrompt,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updatedTools': ?switch (updatedTools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessAiControlsMcpServerUpdatedTool,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      authConfigSummary: pulumi.decodeNullableObject(
        map['authConfigSummary'],
        GetZeroTrustAccessAiControlsMcpServerAuthConfigSummary.fromMap,
      ),
      authType: pulumi.decodeOptional(map['authType'], pulumi.decodeString),
      authenticationStatus: pulumi.decodeOptional(
        map['authenticationStatus'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptional(map['error'], pulumi.decodeString),
      errorDetails: pulumi.decodeNullableObject(
        map['errorDetails'],
        GetZeroTrustAccessAiControlsMcpServerErrorDetails.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessAiControlsMcpServerFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isSharedOauthCallbackEnabled: pulumi.decodeOptional(
        map['isSharedOauthCallbackEnabled'],
        pulumi.decodeBool,
      ),
      lastSuccessfulSync: pulumi.decodeOptional(
        map['lastSuccessfulSync'],
        pulumi.decodeString,
      ),
      lastSynced: pulumi.decodeOptional(map['lastSynced'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeOptional(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prompts: pulumi.decodeOptional(
        map['prompts'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      registeredAt: pulumi.decodeOptional(
        map['registeredAt'],
        pulumi.decodeString,
      ),
      secureWebGateway: pulumi.decodeOptional(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tools: pulumi.decodeOptional(
        map['tools'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      updatedPrompts: pulumi.decodeOptional(
        map['updatedPrompts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpServerUpdatedPrompt.fromMap,
        ),
      ),
      updatedTools: pulumi.decodeOptional(
        map['updatedTools'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpServerUpdatedTool.fromMap,
        ),
      ),
    );
  }
}
