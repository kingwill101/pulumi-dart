import 'package:pulumi/pulumi.dart' as pulumi;
import 'waf_payload_logging_key_args.dart';
import 'waf_payload_logging_key_state.dart';

/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleWafPayloadLoggingKey = new cloudflare.WafPayloadLoggingKey("example_waf_payload_logging_key", {
///     publicKey: "Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8=",
///     zoneId: "zone_id",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_waf_payload_logging_key = cloudflare.WafPayloadLoggingKey("example_waf_payload_logging_key",
///     public_key="Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8=",
///     zone_id="zone_id")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleWafPayloadLoggingKey = new Cloudflare.WafPayloadLoggingKey("example_waf_payload_logging_key", new()
///     {
///         PublicKey = "Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8=",
///         ZoneId = "zone_id",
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
/// 		_, err := cloudflare.NewWafPayloadLoggingKey(ctx, "example_waf_payload_logging_key", &cloudflare.WafPayloadLoggingKeyArgs{
/// 			PublicKey: pulumi.String("Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8="),
/// 			ZoneId:    pulumi.String("zone_id"),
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
/// resource "cloudflare_waf_payload_logging_key" "example_waf_payload_logging_key" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   public_key = "Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8="
///   zone_id    = "zone_id"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.WafPayloadLoggingKey;
/// import com.pulumi.cloudflare.WafPayloadLoggingKeyArgs;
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
///         var exampleWafPayloadLoggingKey = new WafPayloadLoggingKey("exampleWafPayloadLoggingKey", WafPayloadLoggingKeyArgs.builder()
///             .publicKey("Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8=")
///             .zoneId("zone_id")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleWafPayloadLoggingKey:
///     type: cloudflare:WafPayloadLoggingKey
///     name: example_waf_payload_logging_key
///     properties:
///       publicKey: Ycig/Zr/pZmklmFUN99nr+taURlYItL91g+NcHGYpB8=
///       zoneId: zone_id
/// ```
///
///
/// ## Import
///
/// &gt; This resource does not currently support `pulumi import`.
class WafPayloadLoggingKey extends pulumi.CustomResource {
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  late final pulumi.Output<String?> accountId;
  /// Defines the X25519 public key, as standard base64 of exactly 32 bytes, that encrypts matched payloads. Cloudflare stores only the public key; keep the private key to decrypt logged payloads.
  late final pulumi.Output<String> publicKey;
  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  late final pulumi.Output<String?> zoneId;

  /// Creates a new [WafPayloadLoggingKey].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WafPayloadLoggingKey]. {@macro pulumi_index_waf_payload_logging_key_waf_payload_logging_key_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WafPayloadLoggingKey(
    String name, {
    WafPayloadLoggingKeyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/wafPayloadLoggingKey:WafPayloadLoggingKey',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
        ) {
    accountId = registerOutput<String?>('accountId');
    publicKey = registerOutput<String>('publicKey');
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Gets an existing [WafPayloadLoggingKey] resource's state with the given [name] and [id].
  static WafPayloadLoggingKey get(
    String name,
    pulumi.Input<String> id, {
    WafPayloadLoggingKeyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return WafPayloadLoggingKey._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  WafPayloadLoggingKey._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/wafPayloadLoggingKey:WafPayloadLoggingKey',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    accountId = registerOutput<String?>('accountId');
    publicKey = registerOutput<String>('publicKey');
    zoneId = registerOutput<String?>('zoneId');
  }

  /// Creates a typed reference to an existing [WafPayloadLoggingKey] resource.
  WafPayloadLoggingKey.reference(String urn)
    : super(
        'cloudflare:index/wafPayloadLoggingKey:WafPayloadLoggingKey',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String?>('accountId');
    publicKey = registerOutput<String>('publicKey');
    zoneId = registerOutput<String?>('zoneId');
  }
}
