import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_service_token_args.dart';
import 'zero_trust_access_service_token_state.dart';

/// Accepted Permissions
///
/// - `Access: Service Tokens Read`
/// - `Access: Service Tokens Write`
/// - `Individual Access Service Token Admin`
/// - `Individual Access Service Token Read`
/// - `Zero Trust Read`
/// - `Zero Trust Write`
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleZeroTrustAccessServiceToken = new cloudflare.ZeroTrustAccessServiceToken("example_zero_trust_access_service_token", {
///     name: "CI/CD token",
///     zoneId: "zone_id",
///     clientSecretVersion: 0,
///     duration: "60m",
///     enabled: true,
///     previousClientSecretExpiresAt: "2014-01-01T05:20:00.12345Z",
///     tags: {
///         environment: "production",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_zero_trust_access_service_token = cloudflare.ZeroTrustAccessServiceToken("example_zero_trust_access_service_token",
///     name="CI/CD token",
///     zone_id="zone_id",
///     client_secret_version=float(0),
///     duration="60m",
///     enabled=True,
///     previous_client_secret_expires_at="2014-01-01T05:20:00.12345Z",
///     tags={
///         "environment": "production",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleZeroTrustAccessServiceToken = new Cloudflare.ZeroTrustAccessServiceToken("example_zero_trust_access_service_token", new()
///     {
///         Name = "CI/CD token",
///         ZoneId = "zone_id",
///         ClientSecretVersion = 0.0,
///         Duration = "60m",
///         Enabled = true,
///         PreviousClientSecretExpiresAt = "2014-01-01T05:20:00.12345Z",
///         Tags =
///         {
///             { "environment", "production" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-cloudflare/sdk/v6/go/cloudflare"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudflare.NewZeroTrustAccessServiceToken(ctx, "example_zero_trust_access_service_token", &cloudflare.ZeroTrustAccessServiceTokenArgs{
/// 			Name:                          pulumi.String("CI/CD token"),
/// 			ZoneId:                        pulumi.String("zone_id"),
/// 			ClientSecretVersion:           pulumi.Float64(0),
/// 			Duration:                      pulumi.String("60m"),
/// 			Enabled:                       pulumi.Bool(true),
/// 			PreviousClientSecretExpiresAt: pulumi.String("2014-01-01T05:20:00.12345Z"),
/// 			Tags: pulumi.StringMap{
/// 				"environment": pulumi.String("production"),
/// 			},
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
/// resource "cloudflare_zero_trust_access_service_token" "example_zero_trust_access_service_token" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                              = "CI/CD token"
///   zone_id                           = "zone_id"
///   client_secret_version             = 0
///   duration                          = "60m"
///   enabled                           = true
///   previous_client_secret_expires_at = "2014-01-01T05:20:00.12345Z"
///   tags = {
///     "environment" = "production"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.ZeroTrustAccessServiceToken;
/// import com.pulumi.cloudflare.ZeroTrustAccessServiceTokenArgs;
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
///         var exampleZeroTrustAccessServiceToken = new ZeroTrustAccessServiceToken("exampleZeroTrustAccessServiceToken", ZeroTrustAccessServiceTokenArgs.builder()
///             .name("CI/CD token")
///             .zoneId("zone_id")
///             .clientSecretVersion(0.0)
///             .duration("60m")
///             .enabled(true)
///             .previousClientSecretExpiresAt("2014-01-01T05:20:00.12345Z")
///             .tags(Map.of("environment", "production"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleZeroTrustAccessServiceToken:
///     type: cloudflare:ZeroTrustAccessServiceToken
///     name: example_zero_trust_access_service_token
///     properties:
///       name: CI/CD token
///       zoneId: zone_id
///       clientSecretVersion: 0
///       duration: 60m
///       enabled: true
///       previousClientSecretExpiresAt: 2014-01-01T05:20:00.12345Z
///       tags:
///         environment: production
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/zeroTrustAccessServiceToken:ZeroTrustAccessServiceToken example '<{accounts|zones}/{account_id|zone_id}>/<service_token_id>'
/// ```
class ZeroTrustAccessServiceToken extends pulumi.CustomResource {
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  late final pulumi.Output<String?> accountId;

  /// The Client ID for the service token. Access will check for this value in the `CF-Access-Client-ID` request header.
  late final pulumi.Output<String> clientId;

  /// The Client Secret for the service token. Access will check for this value in the `CF-Access-Client-Secret` request header.
  late final pulumi.Output<String> clientSecret;

  /// A version number identifying the current `clientSecret` associated with the service token. Incrementing it triggers a rotation; the previous secret will still be accepted until the time indicated by `previousClientSecretExpiresAt`. If the service token was reported as leaked, `previousClientSecretExpiresAt` is not required, may not be in the future, and the previous secret is discarded immediately.
  late final pulumi.Output<double> clientSecretVersion;

  /// The duration for how long the service token will be valid. Must be in the format `300ms` or `2h45m`, or the special value `forever` for non-expiring tokens. Valid time units are: ns, us (or µs), ms, s, m, h. The default is 1 year in hours (8760h).
  late final pulumi.Output<String> duration;

  /// Whether the service token is enabled. A disabled service token cannot be used to authenticate; both its current and previous `clientSecret` stop being accepted, but the token itself is preserved and can be re-enabled. A service token reported as leaked is disabled automatically and cannot be re-enabled until its secret is rotated; attempting to do so returns a 409. Defaults to enabled when omitted on create.
  late final pulumi.Output<bool> enabled;
  late final pulumi.Output<String> expiresAt;

  /// Where the leaked `clientSecret` was found, if provided by the reporter. Omitted if the token has not been reported as leaked.
  late final pulumi.Output<String> leakReportUrl;

  /// When a secret scanning partner reported this service token's `clientSecret` as leaked. A leaked service token is disabled and must be rotated before it can be re-enabled. Cleared once the secret is rotated. Omitted if the token has not been reported as leaked.
  late final pulumi.Output<String> leakReportedAt;

  /// The secret scanning partner that reported the leak. Omitted if the token has not been reported as leaked.
  late final pulumi.Output<String> leakReporter;

  /// The name of the service token.
  late final pulumi.Output<String> name;

  /// The expiration of the previous `clientSecret`. This can be modified at any point after a rotation. For example, you may extend it further into the future if you need more time to update services with the new secret; or move it into the past to immediately invalidate the previous token in case of compromise. Rotating a service token that was reported as leaked discards the previous secret entirely, so no grace period can be set.
  late final pulumi.Output<String?> previousClientSecretExpiresAt;

  /// Tags associated with the service token, as key-value pairs. On update, replaces all existing tags.
  late final pulumi.Output<Map<String, String>?> tags;

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  late final pulumi.Output<String?> zoneId;

  /// Creates a new [ZeroTrustAccessServiceToken].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ZeroTrustAccessServiceToken]. {@macro pulumi_index_zero_trust_access_service_token_zero_trust_access_service_token_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ZeroTrustAccessServiceToken(
    String name, {
    ZeroTrustAccessServiceTokenArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/zeroTrustAccessServiceToken:ZeroTrustAccessServiceToken',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
         additionalSecretOutputs: const ['clientSecret'],
       ) {
    accountId = registerOutput<String?>('accountId');
    clientId = registerOutput<String>('clientId');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    clientSecretVersion = registerOutput<double>('clientSecretVersion');
    duration = registerOutput<String>('duration');
    enabled = registerOutput<bool>('enabled');
    expiresAt = registerOutput<String>('expiresAt');
    leakReportUrl = registerOutput<String>('leakReportUrl');
    leakReportedAt = registerOutput<String>('leakReportedAt');
    leakReporter = registerOutput<String>('leakReporter');
    this.name = registerOutput<String>('name');
    previousClientSecretExpiresAt = registerOutput<String?>(
      'previousClientSecretExpiresAt',
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Gets an existing [ZeroTrustAccessServiceToken] resource's state with the given [name] and [id].
  static ZeroTrustAccessServiceToken get(
    String name,
    pulumi.Input<String> id, {
    ZeroTrustAccessServiceTokenState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ZeroTrustAccessServiceToken._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ZeroTrustAccessServiceToken._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/zeroTrustAccessServiceToken:ZeroTrustAccessServiceToken',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accountId = registerOutput<String?>('accountId');
    clientId = registerOutput<String>('clientId');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    clientSecretVersion = registerOutput<double>('clientSecretVersion');
    duration = registerOutput<String>('duration');
    enabled = registerOutput<bool>('enabled');
    expiresAt = registerOutput<String>('expiresAt');
    leakReportUrl = registerOutput<String>('leakReportUrl');
    leakReportedAt = registerOutput<String>('leakReportedAt');
    leakReporter = registerOutput<String>('leakReporter');
    this.name = registerOutput<String>('name');
    previousClientSecretExpiresAt = registerOutput<String?>(
      'previousClientSecretExpiresAt',
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Creates a typed reference to an existing [ZeroTrustAccessServiceToken] resource.
  ZeroTrustAccessServiceToken.reference(String urn)
    : super(
        'cloudflare:index/zeroTrustAccessServiceToken:ZeroTrustAccessServiceToken',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['clientSecret'],
        isResourceReference: true,
      ) {
    accountId = registerOutput<String?>('accountId');
    clientId = registerOutput<String>('clientId');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    clientSecretVersion = registerOutput<double>('clientSecretVersion');
    duration = registerOutput<String>('duration');
    enabled = registerOutput<bool>('enabled');
    expiresAt = registerOutput<String>('expiresAt');
    leakReportUrl = registerOutput<String>('leakReportUrl');
    leakReportedAt = registerOutput<String>('leakReportedAt');
    leakReporter = registerOutput<String>('leakReporter');
    name = registerOutput<String>('name');
    previousClientSecretExpiresAt = registerOutput<String?>(
      'previousClientSecretExpiresAt',
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    zoneId = registerOutput<String?>('zoneId');
  }
}
