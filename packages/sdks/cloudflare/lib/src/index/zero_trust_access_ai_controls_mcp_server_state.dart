// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_server_auth_config_summary.dart';
import 'zero_trust_access_ai_controls_mcp_server_error_details.dart';
import 'zero_trust_access_ai_controls_mcp_server_updated_prompt.dart';
import 'zero_trust_access_ai_controls_mcp_server_updated_tool.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessAiControlsMcpServer resources.
class const ZeroTrustAccessAiControlsMcpServerState({
  final pulumi.Input<String?>? accountId,

  /// Safe subset of auth*credentials surfaced to the dashboard. Includes auth*mode (dcr|manual), has*client*secret, client*secret*version, and the OAuth endpoints + client*id for manual servers. Never includes the secret value.
  final pulumi.Input<ZeroTrustAccessAiControlsMcpServerAuthConfigSummary?>?
  authConfigSummary,

  /// Credential configuration for the upstream MCP server. For auth*type "bearer", either a raw token string (e.g. "sk-abc123"), which is wrapped server-side as `Authorization: Bearer &lt;token&gt;`, or a JSON-encoded object of the form `{"headers":{"Header-Name":"value",...}}` for custom or multiple static headers (e.g. Cloudflare Access service tokens: `{"headers":{"cf-access-client-id":"...","cf-access-client-secret":"..."}}`). For auth*type "oauth" with a pre-registered client, send a JSON-encoded object containing `auth_mode:"manual"`, `config.authorization_endpoint`, `config.token_endpoint`, and `registration_info.client_id`. Also provide `registration_info.redirect_uris` unless `isSharedOauthCallbackEnabled` is true. Optional fields include `config.issuer`, `config.revocation_endpoint`, `registration_info.scope`, and `registration_info.token_endpoint_auth_method`. Send the client secret in the separate `clientSecret` field. Omit `authCredentials` on update to preserve the existing configuration.
  final pulumi.Input<String?>? authCredentials,

  /// Authentication method used to connect to the upstream MCP server.
  /// Available values: "oauth", "bearer", "unauthenticated".
  final pulumi.Input<String?>? authType,

  /// Whether administrative authentication is required before capabilities can be synced. Manual OAuth is user-managed and has no administrative authentication flow.
  /// Available values: "notRequired", "required", "connected", "stale", "manual".
  final pulumi.Input<String?>? authenticationStatus,

  /// Provides 'client*secret' for a pre-registered OAuth client. This field is accepted on create or update only when 'auth*credentials.auth*mode' is 'manual'. It is required when creating an MCP server with manual OAuth credentials or changing an existing server to use manual OAuth credentials. Omit 'client*secret' on update to preserve the existing secret. Provide a new 'client_secret' to rotate the secret. The secret is never returned by read, create, or update requests.
  final pulumi.Input<String?>? clientSecret,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? createdBy,

  /// Optional description of the MCP server.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? error,
  final pulumi.Input<ZeroTrustAccessAiControlsMcpServerErrorDetails?>?
  errorDetails,

  /// URL of the upstream MCP endpoint.
  final pulumi.Input<String?>? hostname,

  /// When true, per-user authorization uses the shared Cloudflare callback URL as the 'redirect*uri' instead of the portal callback URL. The default is false. Set 'is*shared*oauth*callback_enabled' to true to enable the shared Cloudflare callback URL for this MCP server.
  final pulumi.Input<bool?>? isSharedOauthCallbackEnabled,
  final pulumi.Input<String?>? lastSuccessfulSync,
  final pulumi.Input<String?>? lastSynced,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? modifiedBy,

  /// Display name for the MCP server.
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<Map<String, String>>?>? prompts,

  /// Timestamp of the most recent successful admin OAuth registration.
  final pulumi.Input<String?>? registeredAt,

  /// Route outbound traffic to this MCP server through Zero Trust Secure Web Gateway.
  final pulumi.Input<bool?>? secureWebGateway,

  /// Current sync state of the server
  /// Available values: "waiting", "ready", "stale", "error".
  final pulumi.Input<String?>? status,
  final pulumi.Input<List<Map<String, String>>?>? tools,

  /// Server-wide prompt capability overrides.
  final pulumi.Input<List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?>?
  updatedPrompts,

  /// Server-wide tool capability overrides.
  final pulumi.Input<List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>?>?
  updatedTools,

  /// Unique identifier for the MCP server.
  final pulumi.Input<String?>? zeroTrustAccessAiControlsMcpServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'authConfigSummary':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummary,
            Map<String, dynamic>
          >(authConfigSummary, (value) => value.toMap()),
      'authCredentials': ?authCredentials,
      'authType': ?authType,
      'authenticationStatus': ?authenticationStatus,
      'clientSecret': ?clientSecret,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'error': ?error,
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessAiControlsMcpServerErrorDetails,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'hostname': ?hostname,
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
      'updatedPrompts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>,
            List<Map<String, dynamic>>
          >(
            updatedPrompts,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessAiControlsMcpServerUpdatedPrompt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedTools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>,
            List<Map<String, dynamic>>
          >(
            updatedTools,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessAiControlsMcpServerUpdatedTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zeroTrustAccessAiControlsMcpServerId':
          ?zeroTrustAccessAiControlsMcpServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      authConfigSummary: pulumi.decodeOptionalObjectInput(
        map['authConfigSummary'],
        ZeroTrustAccessAiControlsMcpServerAuthConfigSummary.fromMap,
      ),
      authCredentials: pulumi.decodeOptionalInput(
        map['authCredentials'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      authenticationStatus: pulumi.decodeOptionalInput(
        map['authenticationStatus'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      errorDetails: pulumi.decodeOptionalObjectInput(
        map['errorDetails'],
        ZeroTrustAccessAiControlsMcpServerErrorDetails.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      isSharedOauthCallbackEnabled: pulumi.decodeOptionalInput(
        map['isSharedOauthCallbackEnabled'],
        pulumi.decodeBool,
      ),
      lastSuccessfulSync: pulumi.decodeOptionalInput(
        map['lastSuccessfulSync'],
        pulumi.decodeString,
      ),
      lastSynced: pulumi.decodeOptionalInput(
        map['lastSynced'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prompts: pulumi.decodeOptionalInput(
        map['prompts'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      registeredAt: pulumi.decodeOptionalInput(
        map['registeredAt'],
        pulumi.decodeString,
      ),
      secureWebGateway: pulumi.decodeOptionalInput(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      updatedPrompts: pulumi.decodeOptionalInput(
        map['updatedPrompts'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessAiControlsMcpServerUpdatedPrompt.fromMap,
        ),
      ),
      updatedTools: pulumi.decodeOptionalInput(
        map['updatedTools'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessAiControlsMcpServerUpdatedTool.fromMap,
        ),
      ),
      zeroTrustAccessAiControlsMcpServerId: pulumi.decodeOptionalInput(
        map['zeroTrustAccessAiControlsMcpServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
