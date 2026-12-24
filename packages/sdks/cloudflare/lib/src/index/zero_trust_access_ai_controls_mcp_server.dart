import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_server_args.dart';
import 'zero_trust_access_ai_controls_mcp_server_auth_config_summary.dart';
import 'zero_trust_access_ai_controls_mcp_server_error_details.dart';
import 'zero_trust_access_ai_controls_mcp_server_state.dart';
import 'zero_trust_access_ai_controls_mcp_server_updated_prompt.dart';
import 'zero_trust_access_ai_controls_mcp_server_updated_tool.dart';

/// Accepted Permissions
///
/// - `MCP Portals Read`
/// - `MCP Portals Write`
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const config = new pulumi.Config();
/// const cloudflareAccountId = config.require("cloudflareAccountId");
/// const mcpOauthClientId = config.require("mcpOauthClientId");
/// const mcpOauthClientSecret = config.require("mcpOauthClientSecret");
/// const exampleZeroTrustAccessAiControlsMcpServer = new cloudflare.ZeroTrustAccessAiControlsMcpServer("example_zero_trust_access_ai_controls_mcp_server", {
///     accountId: cloudflareAccountId,
///     zeroTrustAccessAiControlsMcpServerId: "github",
///     authType: "oauth",
///     hostname: "https://github-mcp.example.com/mcp",
///     name: "GitHub MCP Server",
///     authCredentials: JSON.stringify({
///         auth_mode: "manual",
///         config: {
///             authorization_endpoint: "https://github.com/login/oauth/authorize",
///             token_endpoint: "https://github.com/login/oauth/access_token",
///         },
///         registration_info: {
///             client_id: mcpOauthClientId,
///             token_endpoint_auth_method: "client_secret_basic",
///             scope: "repo read:user",
///         },
///     }),
///     clientSecret: mcpOauthClientSecret,
///     isSharedOauthCallbackEnabled: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import json
/// import pulumi_cloudflare as cloudflare
///
/// config = pulumi.Config()
/// cloudflare_account_id = config.require("cloudflareAccountId")
/// mcp_oauth_client_id = config.require("mcpOauthClientId")
/// mcp_oauth_client_secret = config.require("mcpOauthClientSecret")
/// example_zero_trust_access_ai_controls_mcp_server = cloudflare.ZeroTrustAccessAiControlsMcpServer("example_zero_trust_access_ai_controls_mcp_server",
///     account_id=cloudflare_account_id,
///     zero_trust_access_ai_controls_mcp_server_id="github",
///     auth_type="oauth",
///     hostname="https://github-mcp.example.com/mcp",
///     name="GitHub MCP Server",
///     auth_credentials=json.dumps({
///         "auth_mode": "manual",
///         "config": {
///             "authorization_endpoint": "https://github.com/login/oauth/authorize",
///             "token_endpoint": "https://github.com/login/oauth/access_token",
///         },
///         "registration_info": {
///             "client_id": mcp_oauth_client_id,
///             "token_endpoint_auth_method": "client_secret_basic",
///             "scope": "repo read:user",
///         },
///     }),
///     client_secret=mcp_oauth_client_secret,
///     is_shared_oauth_callback_enabled=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using System.Text.Json;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var config = new Config();
///     var cloudflareAccountId = config.Require("cloudflareAccountId");
///     var mcpOauthClientId = config.Require("mcpOauthClientId");
///     var mcpOauthClientSecret = config.Require("mcpOauthClientSecret");
///     var exampleZeroTrustAccessAiControlsMcpServer = new Cloudflare.ZeroTrustAccessAiControlsMcpServer("example_zero_trust_access_ai_controls_mcp_server", new()
///     {
///         AccountId = cloudflareAccountId,
///         ZeroTrustAccessAiControlsMcpServerId = "github",
///         AuthType = "oauth",
///         Hostname = "https://github-mcp.example.com/mcp",
///         Name = "GitHub MCP Server",
///         AuthCredentials = JsonSerializer.Serialize(new Dictionary<string, object?>
///         {
///             ["auth_mode"] = "manual",
///             ["config"] = new Dictionary<string, object?>
///             {
///                 ["authorization_endpoint"] = "https://github.com/login/oauth/authorize",
///                 ["token_endpoint"] = "https://github.com/login/oauth/access_token",
///             },
///             ["registration_info"] = new Dictionary<string, object?>
///             {
///                 ["client_id"] = mcpOauthClientId,
///                 ["token_endpoint_auth_method"] = "client_secret_basic",
///                 ["scope"] = "repo read:user",
///             },
///         }),
///         ClientSecret = mcpOauthClientSecret,
///         IsSharedOauthCallbackEnabled = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"encoding/json"
///
/// 	"github.com/pulumi/pulumi-cloudflare/sdk/v6/go/cloudflare"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi/config"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		cfg := config.New(ctx, "")
/// 		cloudflareAccountId := cfg.Require("cloudflareAccountId")
/// 		mcpOauthClientId := cfg.Require("mcpOauthClientId")
/// 		mcpOauthClientSecret := cfg.Require("mcpOauthClientSecret")
/// 		tmpJSON0, err := json.Marshal(map[string]interface{}{
/// 			"auth_mode": "manual",
/// 			"config": map[string]string{
/// 				"authorization_endpoint": "https://github.com/login/oauth/authorize",
/// 				"token_endpoint":         "https://github.com/login/oauth/access_token",
/// 			},
/// 			"registration_info": map[string]string{
/// 				"client_id":                  mcpOauthClientId,
/// 				"token_endpoint_auth_method": "client_secret_basic",
/// 				"scope":                      "repo read:user",
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		json0 := string(tmpJSON0)
/// 		_, err = cloudflare.NewZeroTrustAccessAiControlsMcpServer(ctx, "example_zero_trust_access_ai_controls_mcp_server", &cloudflare.ZeroTrustAccessAiControlsMcpServerArgs{
/// 			AccountId:                            pulumi.String(cloudflareAccountId),
/// 			ZeroTrustAccessAiControlsMcpServerId: pulumi.String("github"),
/// 			AuthType:                             pulumi.String("oauth"),
/// 			Hostname:                             pulumi.String("https://github-mcp.example.com/mcp"),
/// 			Name:                                 pulumi.String("GitHub MCP Server"),
/// 			AuthCredentials:                      pulumi.String(json0),
/// 			ClientSecret:                         pulumi.String(mcpOauthClientSecret),
/// 			IsSharedOauthCallbackEnabled:         pulumi.Bool(true),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     cloudflare = {
///       source = "pulumi/cloudflare"
///     }
///   }
/// }
///
/// resource "cloudflare_zero_trust_access_ai_controls_mcp_server" "example_zero_trust_access_ai_controls_mcp_server" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   account_id = var.cloudflareAccountId
///   id         = "github"
///   auth_type  = "oauth"
///   hostname   = "https://github-mcp.example.com/mcp"
///   name       = "GitHub MCP Server"
///   auth_credentials = jsonencode({
///     "auth_mode" = "manual"
///     "config" = {
///       "authorization_endpoint" = "https://github.com/login/oauth/authorize"
///       "token_endpoint"         = "https://github.com/login/oauth/access_token"
///     }
///     "registration_info" = {
///       "client_id"                  = var.mcpOauthClientId
///       "token_endpoint_auth_method" = "client_secret_basic"
///       "scope"                      = "repo read:user"
///     }
///   })
///   client_secret                    = var.mcpOauthClientSecret
///   is_shared_oauth_callback_enabled = true
/// }
/// variable "cloudflareAccountId" {
///   type = string
/// }
/// variable "mcpOauthClientId" {
///   type = string
/// }
/// variable "mcpOauthClientSecret" {
///   type = string
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.ZeroTrustAccessAiControlsMcpServer;
/// import com.pulumi.cloudflare.ZeroTrustAccessAiControlsMcpServerArgs;
/// import static com.pulumi.codegen.internal.Serialization.*;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         final var config = ctx.config();
///         final var cloudflareAccountId = config.require("cloudflareAccountId");
///         final var mcpOauthClientId = config.require("mcpOauthClientId");
///         final var mcpOauthClientSecret = config.require("mcpOauthClientSecret");
///         var exampleZeroTrustAccessAiControlsMcpServer = new ZeroTrustAccessAiControlsMcpServer("exampleZeroTrustAccessAiControlsMcpServer", ZeroTrustAccessAiControlsMcpServerArgs.builder()
///             .accountId(cloudflareAccountId)
///             .zeroTrustAccessAiControlsMcpServerId("github")
///             .authType("oauth")
///             .hostname("https://github-mcp.example.com/mcp")
///             .name("GitHub MCP Server")
///             .authCredentials(serializeJson(
///                 jsonObject(
///                     jsonProperty("auth_mode", "manual"),
///                     jsonProperty("config", jsonObject(
///                         jsonProperty("authorization_endpoint", "https://github.com/login/oauth/authorize"),
///                         jsonProperty("token_endpoint", "https://github.com/login/oauth/access_token")
///                     )),
///                     jsonProperty("registration_info", jsonObject(
///                         jsonProperty("client_id", mcpOauthClientId),
///                         jsonProperty("token_endpoint_auth_method", "client_secret_basic"),
///                         jsonProperty("scope", "repo read:user")
///                     ))
///                 )))
///             .clientSecret(mcpOauthClientSecret)
///             .isSharedOauthCallbackEnabled(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// configuration:
///   cloudflareAccountId:
///     type: string
///   mcpOauthClientId:
///     type: string
///   mcpOauthClientSecret:
///     type: string
/// resources:
///   exampleZeroTrustAccessAiControlsMcpServer:
///     type: cloudflare:ZeroTrustAccessAiControlsMcpServer
///     name: example_zero_trust_access_ai_controls_mcp_server
///     properties:
///       accountId: ${cloudflareAccountId}
///       zeroTrustAccessAiControlsMcpServerId: github
///       authType: oauth
///       hostname: https://github-mcp.example.com/mcp
///       name: GitHub MCP Server
///       authCredentials:
///         fn::toJSON:
///           auth_mode: manual
///           config:
///             authorization_endpoint: https://github.com/login/oauth/authorize
///             token_endpoint: https://github.com/login/oauth/access_token
///           registration_info:
///             client_id: ${mcpOauthClientId}
///             token_endpoint_auth_method: client_secret_basic
///             scope: repo read:user
///       clientSecret: ${mcpOauthClientSecret}
///       isSharedOauthCallbackEnabled: true
/// ```
///
///
/// `authCredentials` and `clientSecret` are write-only and cannot be recovered by import. Omitting either value on update preserves the existing credential. Because the API does not return `authCredentials`, Terraform cannot automatically detect and restore out-of-band OAuth metadata changes; inspect the computed `authConfigSummary` for the current non-secret metadata. Terraform's `sensitive` marker hides credential values from normal output but still stores them in state, so use a protected state backend with restricted access.
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/zeroTrustAccessAiControlsMcpServer:ZeroTrustAccessAiControlsMcpServer example '<account_id>/<id>'
/// ```
class ZeroTrustAccessAiControlsMcpServer extends pulumi.CustomResource {
  late final pulumi.Output<String> accountId;

  /// Safe subset of auth*credentials surfaced to the dashboard. Includes auth*mode (dcr|manual), has*client*secret, client*secret*version, and the OAuth endpoints + client*id for manual servers. Never includes the secret value.
  late final pulumi.Output<ZeroTrustAccessAiControlsMcpServerAuthConfigSummary>
  authConfigSummary;

  /// Credential configuration for the upstream MCP server. For auth*type "bearer", either a raw token string (e.g. "sk-abc123"), which is wrapped server-side as `Authorization: Bearer &lt;token&gt;`, or a JSON-encoded object of the form `{"headers":{"Header-Name":"value",...}}` for custom or multiple static headers (e.g. Cloudflare Access service tokens: `{"headers":{"cf-access-client-id":"...","cf-access-client-secret":"..."}}`). For auth*type "oauth" with a pre-registered client, send a JSON-encoded object containing `auth_mode:"manual"`, `config.authorization_endpoint`, `config.token_endpoint`, and `registration_info.client_id`. Also provide `registration_info.redirect_uris` unless `isSharedOauthCallbackEnabled` is true. Optional fields include `config.issuer`, `config.revocation_endpoint`, `registration_info.scope`, and `registration_info.token_endpoint_auth_method`. Send the client secret in the separate `clientSecret` field. Omit `authCredentials` on update to preserve the existing configuration.
  late final pulumi.Output<String?> authCredentials;

  /// Authentication method used to connect to the upstream MCP server.
  /// Available values: "oauth", "bearer", "unauthenticated".
  late final pulumi.Output<String> authType;

  /// Whether administrative authentication is required before capabilities can be synced. Manual OAuth is user-managed and has no administrative authentication flow.
  /// Available values: "notRequired", "required", "connected", "stale", "manual".
  late final pulumi.Output<String> authenticationStatus;

  /// Provides 'client*secret' for a pre-registered OAuth client. This field is accepted on create or update only when 'auth*credentials.auth*mode' is 'manual'. It is required when creating an MCP server with manual OAuth credentials or changing an existing server to use manual OAuth credentials. Omit 'client*secret' on update to preserve the existing secret. Provide a new 'client_secret' to rotate the secret. The secret is never returned by read, create, or update requests.
  late final pulumi.Output<String?> clientSecret;
  late final pulumi.Output<String> createdAt;
  late final pulumi.Output<String> createdBy;

  /// Optional description of the MCP server.
  late final pulumi.Output<String?> description;
  late final pulumi.Output<String> error;
  late final pulumi.Output<ZeroTrustAccessAiControlsMcpServerErrorDetails>
  errorDetails;

  /// URL of the upstream MCP endpoint.
  late final pulumi.Output<String> hostname;

  /// When true, per-user authorization uses the shared Cloudflare callback URL as the 'redirect*uri' instead of the portal callback URL. The default is false. Set 'is*shared*oauth*callback_enabled' to true to enable the shared Cloudflare callback URL for this MCP server.
  late final pulumi.Output<bool> isSharedOauthCallbackEnabled;
  late final pulumi.Output<String> lastSuccessfulSync;
  late final pulumi.Output<String> lastSynced;
  late final pulumi.Output<String> modifiedAt;
  late final pulumi.Output<String> modifiedBy;

  /// Display name for the MCP server.
  late final pulumi.Output<String> name;
  late final pulumi.Output<List<Map<String, String>>> prompts;

  /// Timestamp of the most recent successful admin OAuth registration.
  late final pulumi.Output<String> registeredAt;

  /// Route outbound traffic to this MCP server through Zero Trust Secure Web Gateway.
  late final pulumi.Output<bool> secureWebGateway;

  /// Current sync state of the server
  /// Available values: "waiting", "ready", "stale", "error".
  late final pulumi.Output<String> status;
  late final pulumi.Output<List<Map<String, String>>> tools;

  /// Server-wide prompt capability overrides.
  late final pulumi.Output<
    List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?
  >
  updatedPrompts;

  /// Server-wide tool capability overrides.
  late final pulumi.Output<List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>?>
  updatedTools;

  /// Unique identifier for the MCP server.
  late final pulumi.Output<String> zeroTrustAccessAiControlsMcpServerId;

  /// Creates a new [ZeroTrustAccessAiControlsMcpServer].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ZeroTrustAccessAiControlsMcpServer]. {@macro pulumi_index_zero_trust_access_ai_controls_mcp_server_zero_trust_access_ai_controls_mcp_server_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ZeroTrustAccessAiControlsMcpServer(
    String name, {
    ZeroTrustAccessAiControlsMcpServerArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/zeroTrustAccessAiControlsMcpServer:ZeroTrustAccessAiControlsMcpServer',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
         additionalSecretOutputs: const ['authCredentials', 'clientSecret'],
       ) {
    accountId = registerOutput<String>('accountId');
    authConfigSummary =
        registerOutput<ZeroTrustAccessAiControlsMcpServerAuthConfigSummary>(
          'authConfigSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummary.fromMap,
          ),
        );
    authCredentials = registerOutput<String?>(
      'authCredentials',
      isSecret: true,
    );
    authType = registerOutput<String>('authType');
    authenticationStatus = registerOutput<String>('authenticationStatus');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    createdAt = registerOutput<String>('createdAt');
    createdBy = registerOutput<String>('createdBy');
    description = registerOutput<String?>('description');
    error = registerOutput<String>('error');
    errorDetails =
        registerOutput<ZeroTrustAccessAiControlsMcpServerErrorDetails>(
          'errorDetails',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerErrorDetails.fromMap,
          ),
        );
    hostname = registerOutput<String>('hostname');
    isSharedOauthCallbackEnabled = registerOutput<bool>(
      'isSharedOauthCallbackEnabled',
    );
    lastSuccessfulSync = registerOutput<String>('lastSuccessfulSync');
    lastSynced = registerOutput<String>('lastSynced');
    modifiedAt = registerOutput<String>('modifiedAt');
    modifiedBy = registerOutput<String>('modifiedBy');
    this.name = registerOutput<String>('name');
    prompts = registerOutput<List<Map<String, String>>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    registeredAt = registerOutput<String>('registeredAt');
    secureWebGateway = registerOutput<bool>('secureWebGateway');
    status = registerOutput<String>('status');
    tools = registerOutput<List<Map<String, String>>>(
      'tools',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    updatedPrompts =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?>(
          'updatedPrompts',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedPrompt.fromMap,
            ),
          ),
        );
    updatedTools =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>?>(
          'updatedTools',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedTool.fromMap,
            ),
          ),
        );
    zeroTrustAccessAiControlsMcpServerId = registerOutput<String>(
      'zeroTrustAccessAiControlsMcpServerId',
    );
  }

  /// Gets an existing [ZeroTrustAccessAiControlsMcpServer] resource's state with the given [name] and [id].
  static ZeroTrustAccessAiControlsMcpServer get(
    String name,
    pulumi.Input<String> id, {
    ZeroTrustAccessAiControlsMcpServerState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ZeroTrustAccessAiControlsMcpServer._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ZeroTrustAccessAiControlsMcpServer._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/zeroTrustAccessAiControlsMcpServer:ZeroTrustAccessAiControlsMcpServer',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accountId = registerOutput<String>('accountId');
    authConfigSummary =
        registerOutput<ZeroTrustAccessAiControlsMcpServerAuthConfigSummary>(
          'authConfigSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummary.fromMap,
          ),
        );
    authCredentials = registerOutput<String?>(
      'authCredentials',
      isSecret: true,
    );
    authType = registerOutput<String>('authType');
    authenticationStatus = registerOutput<String>('authenticationStatus');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    createdAt = registerOutput<String>('createdAt');
    createdBy = registerOutput<String>('createdBy');
    description = registerOutput<String?>('description');
    error = registerOutput<String>('error');
    errorDetails =
        registerOutput<ZeroTrustAccessAiControlsMcpServerErrorDetails>(
          'errorDetails',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerErrorDetails.fromMap,
          ),
        );
    hostname = registerOutput<String>('hostname');
    isSharedOauthCallbackEnabled = registerOutput<bool>(
      'isSharedOauthCallbackEnabled',
    );
    lastSuccessfulSync = registerOutput<String>('lastSuccessfulSync');
    lastSynced = registerOutput<String>('lastSynced');
    modifiedAt = registerOutput<String>('modifiedAt');
    modifiedBy = registerOutput<String>('modifiedBy');
    this.name = registerOutput<String>('name');
    prompts = registerOutput<List<Map<String, String>>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    registeredAt = registerOutput<String>('registeredAt');
    secureWebGateway = registerOutput<bool>('secureWebGateway');
    status = registerOutput<String>('status');
    tools = registerOutput<List<Map<String, String>>>(
      'tools',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    updatedPrompts =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?>(
          'updatedPrompts',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedPrompt.fromMap,
            ),
          ),
        );
    updatedTools =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>?>(
          'updatedTools',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedTool.fromMap,
            ),
          ),
        );
    zeroTrustAccessAiControlsMcpServerId = registerOutput<String>(
      'zeroTrustAccessAiControlsMcpServerId',
    );
  }

  /// Creates a typed reference to an existing [ZeroTrustAccessAiControlsMcpServer] resource.
  ZeroTrustAccessAiControlsMcpServer.reference(String urn)
    : super(
        'cloudflare:index/zeroTrustAccessAiControlsMcpServer:ZeroTrustAccessAiControlsMcpServer',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['authCredentials', 'clientSecret'],
        isResourceReference: true,
      ) {
    accountId = registerOutput<String>('accountId');
    authConfigSummary =
        registerOutput<ZeroTrustAccessAiControlsMcpServerAuthConfigSummary>(
          'authConfigSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerAuthConfigSummary.fromMap,
          ),
        );
    authCredentials = registerOutput<String?>(
      'authCredentials',
      isSecret: true,
    );
    authType = registerOutput<String>('authType');
    authenticationStatus = registerOutput<String>('authenticationStatus');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    createdAt = registerOutput<String>('createdAt');
    createdBy = registerOutput<String>('createdBy');
    description = registerOutput<String?>('description');
    error = registerOutput<String>('error');
    errorDetails =
        registerOutput<ZeroTrustAccessAiControlsMcpServerErrorDetails>(
          'errorDetails',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ZeroTrustAccessAiControlsMcpServerErrorDetails.fromMap,
          ),
        );
    hostname = registerOutput<String>('hostname');
    isSharedOauthCallbackEnabled = registerOutput<bool>(
      'isSharedOauthCallbackEnabled',
    );
    lastSuccessfulSync = registerOutput<String>('lastSuccessfulSync');
    lastSynced = registerOutput<String>('lastSynced');
    modifiedAt = registerOutput<String>('modifiedAt');
    modifiedBy = registerOutput<String>('modifiedBy');
    name = registerOutput<String>('name');
    prompts = registerOutput<List<Map<String, String>>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    registeredAt = registerOutput<String>('registeredAt');
    secureWebGateway = registerOutput<bool>('secureWebGateway');
    status = registerOutput<String>('status');
    tools = registerOutput<List<Map<String, String>>>(
      'tools',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
    updatedPrompts =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedPrompt>?>(
          'updatedPrompts',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedPrompt.fromMap,
            ),
          ),
        );
    updatedTools =
        registerOutput<List<ZeroTrustAccessAiControlsMcpServerUpdatedTool>?>(
          'updatedTools',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ZeroTrustAccessAiControlsMcpServerUpdatedTool.fromMap,
            ),
          ),
        );
    zeroTrustAccessAiControlsMcpServerId = registerOutput<String>(
      'zeroTrustAccessAiControlsMcpServerId',
    );
  }
}
