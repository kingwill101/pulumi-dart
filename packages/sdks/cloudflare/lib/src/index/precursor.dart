import 'package:pulumi/pulumi.dart' as pulumi;
import 'precursor_args.dart';
import 'precursor_rule.dart';
import 'precursor_state.dart';

/// Accepted Permissions
///
/// - `Precursor Read`
/// - `Precursor Write`
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const examplePrecursor = new cloudflare.Precursor("example_precursor", {
///     zoneId: "023e105f4ecef8ad9ca31a8372d0c353",
///     mode: "monitor",
///     rules: [{
///         expression: "http.request.uri.path eq \"/login\"",
///         showInterstitial: true,
///         description: "Show an interstitial on the login path",
///         enabled: true,
///     }],
///     showInterstitial: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_precursor = cloudflare.Precursor("example_precursor",
///     zone_id="023e105f4ecef8ad9ca31a8372d0c353",
///     mode="monitor",
///     rules=[{
///         "expression": "http.request.uri.path eq \"/login\"",
///         "show_interstitial": True,
///         "description": "Show an interstitial on the login path",
///         "enabled": True,
///     }],
///     show_interstitial=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var examplePrecursor = new Cloudflare.Precursor("example_precursor", new()
///     {
///         ZoneId = "023e105f4ecef8ad9ca31a8372d0c353",
///         Mode = "monitor",
///         Rules = new[]
///         {
///             new Cloudflare.Inputs.PrecursorRuleArgs
///             {
///                 Expression = "http.request.uri.path eq \"/login\"",
///                 ShowInterstitial = true,
///                 Description = "Show an interstitial on the login path",
///                 Enabled = true,
///             },
///         },
///         ShowInterstitial = true,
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
/// 		_, err := cloudflare.NewPrecursor(ctx, "example_precursor", &cloudflare.PrecursorArgs{
/// 			ZoneId: pulumi.String("023e105f4ecef8ad9ca31a8372d0c353"),
/// 			Mode:   pulumi.String("monitor"),
/// 			Rules: cloudflare.PrecursorRuleArray{
/// 				&cloudflare.PrecursorRuleArgs{
/// 					Expression:       pulumi.String("http.request.uri.path eq \"/login\""),
/// 					ShowInterstitial: pulumi.Bool(true),
/// 					Description:      pulumi.String("Show an interstitial on the login path"),
/// 					Enabled:          pulumi.Bool(true),
/// 				},
/// 			},
/// 			ShowInterstitial: pulumi.Bool(true),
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
/// resource "cloudflare_precursor" "example_precursor" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   zone_id = "023e105f4ecef8ad9ca31a8372d0c353"
///   mode    = "monitor"
///   rules = [{
///     expression        = "http.request.uri.path eq \"/login\""
///     show_interstitial = true
///     description       = "Show an interstitial on the login path"
///     enabled           = true
///   }]
///   show_interstitial = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.Precursor;
/// import com.pulumi.cloudflare.PrecursorArgs;
/// import com.pulumi.cloudflare.inputs.PrecursorRuleArgs;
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
///         var examplePrecursor = new Precursor("examplePrecursor", PrecursorArgs.builder()
///             .zoneId("023e105f4ecef8ad9ca31a8372d0c353")
///             .mode("monitor")
///             .rules(PrecursorRuleArgs.builder()
///                 .expression("http.request.uri.path eq \"/login\"")
///                 .showInterstitial(true)
///                 .description("Show an interstitial on the login path")
///                 .enabled(true)
///                 .build())
///             .showInterstitial(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   examplePrecursor:
///     type: cloudflare:Precursor
///     name: example_precursor
///     properties:
///       zoneId: 023e105f4ecef8ad9ca31a8372d0c353
///       mode: monitor
///       rules:
///         - expression: http.request.uri.path eq "/login"
///           showInterstitial: true
///           description: Show an interstitial on the login path
///           enabled: true
///       showInterstitial: true
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/precursor:Precursor example '<zone_id>/<cloudflare_version>'
/// ```
class Precursor extends pulumi.CustomResource {
  /// Controls Precursor detection for the zone. `off` disables detection,
  /// `monitor` records detections without affecting bot scores, and `arm`
  /// allows detections to affect bot scores.
  /// Available values: "off", "monitor", "arm".
  late final pulumi.Output<String> mode;
  /// The ordered list of Precursor rules for the zone.
  late final pulumi.Output<List<PrecursorRule>> rules;
  /// Whether Precursor shows an interstitial when it takes action on a
  /// request.
  late final pulumi.Output<bool?> showInterstitial;
  /// Identifier.
  late final pulumi.Output<String> zoneId;

  /// Creates a new [Precursor].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Precursor]. {@macro pulumi_index_precursor_precursor_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Precursor(
    String name, {
    PrecursorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/precursor:Precursor',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
        ) {
    mode = registerOutput<String>('mode');
    rules = registerOutput<List<PrecursorRule>>('rules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<PrecursorRule>(guardedValue, (value) => PrecursorRule.fromMap((value as Map).cast<String, dynamic>())); });
    showInterstitial = registerOutput<bool?>('showInterstitial');
    zoneId = registerOutput<String>('zoneId');
  }

  /// Gets an existing [Precursor] resource's state with the given [name] and [id].
  static Precursor get(
    String name,
    pulumi.Input<String> id, {
    PrecursorState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Precursor._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Precursor._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/precursor:Precursor',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    mode = registerOutput<String>('mode');
    rules = registerOutput<List<PrecursorRule>>('rules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<PrecursorRule>(guardedValue, (value) => PrecursorRule.fromMap((value as Map).cast<String, dynamic>())); });
    showInterstitial = registerOutput<bool?>('showInterstitial');
    zoneId = registerOutput<String>('zoneId');
  }

  /// Creates a typed reference to an existing [Precursor] resource.
  Precursor.reference(String urn)
    : super(
        'cloudflare:index/precursor:Precursor',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    mode = registerOutput<String>('mode');
    rules = registerOutput<List<PrecursorRule>>('rules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<PrecursorRule>(guardedValue, (value) => PrecursorRule.fromMap((value as Map).cast<String, dynamic>())); });
    showInterstitial = registerOutput<bool?>('showInterstitial');
    zoneId = registerOutput<String>('zoneId');
  }
}
