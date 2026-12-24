// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_action_gateway_mcp_server_action_gateway_mcp_server_args_doc}
/// The set of arguments for ActionGatewayMcpServer.
/// {@endtemplate}
/// {@macro pulumi_index_action_gateway_mcp_server_action_gateway_mcp_server_args_doc}
class const ActionGatewayMcpServerArgs({
  /// For `secret`: the key or token itself, sent in the `Authorization` header. The API never returns it, so Terraform cannot detect changes made outside of Terraform, but it is stored in state. Conflicts with `credentialRef` and `apiKeyWo`.
  final pulumi.Input<String?>? apiKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// For `secret`: the key or token, as a write-only argument that is never stored in state. Requires Terraform 1.11 or later and `apiKeyWoVersion`.
  final pulumi.Input<String?>? apiKeyWo,

  /// The version of `apiKeyWo`. Changing it registers the server again with the new key.
  final pulumi.Input<int?>? apiKeyWoVersion,

  /// For `secret`: a reference to a secret your team stores with DigitalOcean. Conflicts with `apiKey` and `apiKeyWo`.
  final pulumi.Input<String?>? credentialRef,

  /// How requests to the server authenticate: `none` (the default), `secret`, or `connection`.
  final pulumi.Input<String?>? credentialRefSource,

  /// The description shown on the server's catalog card, at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// The slugs of the discovered tools to enable, such as `docsSearch`. Every other tool of the server is disabled. When omitted, Terraform does not manage which tools are enabled. Changing this discovers the server's tools again before enabling them.
  final pulumi.Input<List<String>?>? enabledTools,

  /// The HTTPS URL of the server's MCP endpoint. Its host must resolve only to public IP addresses.
  required final pulumi.Input<String> endpoint,

  /// How long, in seconds, a user's authorization may be reused before they must consent again. `0` means 30 days.
  final pulumi.Input<int?>? oauthAuthorizationTtlSeconds,

  /// For `connection`: the OAuth authorization endpoint, on the endpoint's host or another host under the same registrable domain.
  final pulumi.Input<String?>? oauthAuthorizeUrl,

  /// For `connection`: the client ID of your team's OAuth client for the server. Each user of the server then authorizes individually.
  final pulumi.Input<String?>? oauthClientId,

  /// For `connection`: the client secret of your team's OAuth client. The API never returns it, but it is stored in state. Conflicts with `oauthClientSecretWo`.
  final pulumi.Input<String?>? oauthClientSecret,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// For `connection`: the client secret, as a write-only argument that is never stored in state. Requires Terraform 1.11 or later and `oauthClientSecretWoVersion`.
  final pulumi.Input<String?>? oauthClientSecretWo,

  /// The version of `oauthClientSecretWo`. Changing it registers the server again with the new secret.
  final pulumi.Input<int?>? oauthClientSecretWoVersion,

  /// For `connection`: the scopes to request from each user, 1 to 64 of them.
  final pulumi.Input<List<String>?>? oauthScopes,

  /// For `connection`: the OAuth token endpoint, under the same rules as `oauthAuthorizeUrl`.
  final pulumi.Input<String?>? oauthTokenUrl,

  /// The identifier for the server, unique within your team. It must start with a lowercase letter and contain at most 64 characters from `[a-z0-9-]`.
  required final pulumi.Input<String> serverRef,

  /// For `connection`: the actor ID of a user who has authorized the server. The tools of such a server are discovered and verified as this user, so `enabledTools` requires it. Adding or changing it discovers the server's tools again.
  final pulumi.Input<String?>? syncUserId,

  /// The MCP transport. Only `streamableHttp`, the default, is supported.
  final pulumi.Input<String?>? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'credentialRef': ?credentialRef,
      'credentialRefSource': ?credentialRefSource,
      'description': ?description,
      'enabledTools': ?enabledTools,
      'endpoint': endpoint,
      'oauthAuthorizationTtlSeconds': ?oauthAuthorizationTtlSeconds,
      'oauthAuthorizeUrl': ?oauthAuthorizeUrl,
      'oauthClientId': ?oauthClientId,
      'oauthClientSecret': ?oauthClientSecret,
      'oauthClientSecretWo': ?oauthClientSecretWo,
      'oauthClientSecretWoVersion': ?oauthClientSecretWoVersion,
      'oauthScopes': ?oauthScopes,
      'oauthTokenUrl': ?oauthTokenUrl,
      'serverRef': serverRef,
      'syncUserId': ?syncUserId,
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeyWo: pulumi.decodeOptionalInput(
        map['apiKeyWo'],
        pulumi.decodeString,
      ),
      apiKeyWoVersion: pulumi.decodeOptionalInput(
        map['apiKeyWoVersion'],
        pulumi.decodeInt,
      ),
      credentialRef: pulumi.decodeOptionalInput(
        map['credentialRef'],
        pulumi.decodeString,
      ),
      credentialRefSource: pulumi.decodeOptionalInput(
        map['credentialRefSource'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabledTools: pulumi.decodeOptionalInput(
        map['enabledTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      oauthAuthorizationTtlSeconds: pulumi.decodeOptionalInput(
        map['oauthAuthorizationTtlSeconds'],
        pulumi.decodeInt,
      ),
      oauthAuthorizeUrl: pulumi.decodeOptionalInput(
        map['oauthAuthorizeUrl'],
        pulumi.decodeString,
      ),
      oauthClientId: pulumi.decodeOptionalInput(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
      oauthClientSecret: pulumi.decodeOptionalInput(
        map['oauthClientSecret'],
        pulumi.decodeString,
      ),
      oauthClientSecretWo: pulumi.decodeOptionalInput(
        map['oauthClientSecretWo'],
        pulumi.decodeString,
      ),
      oauthClientSecretWoVersion: pulumi.decodeOptionalInput(
        map['oauthClientSecretWoVersion'],
        pulumi.decodeInt,
      ),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      oauthTokenUrl: pulumi.decodeOptionalInput(
        map['oauthTokenUrl'],
        pulumi.decodeString,
      ),
      serverRef: pulumi.decodeInput(map['serverRef'], pulumi.decodeString),
      syncUserId: pulumi.decodeOptionalInput(
        map['syncUserId'],
        pulumi.decodeString,
      ),
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
