import 'package:pulumi/pulumi.dart' as pulumi;
import 'security_insights_configuration_args.dart';
import 'security_insights_configuration_state.dart';

/// Account-level Security Insights configuration for enabling or disabling
/// scheduled security scans.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleSecurityInsightsConfiguration = new cloudflare.SecurityInsightsConfiguration("example_security_insights_configuration", {
///     accountId: "023e105f4ecef8ad9ca31a8372d0c353",
///     scansEnabled: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_security_insights_configuration = cloudflare.SecurityInsightsConfiguration("example_security_insights_configuration",
///     account_id="023e105f4ecef8ad9ca31a8372d0c353",
///     scans_enabled=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleSecurityInsightsConfiguration = new Cloudflare.SecurityInsightsConfiguration("example_security_insights_configuration", new()
///     {
///         AccountId = "023e105f4ecef8ad9ca31a8372d0c353",
///         ScansEnabled = true,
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
/// 		_, err := cloudflare.NewSecurityInsightsConfiguration(ctx, "example_security_insights_configuration", &cloudflare.SecurityInsightsConfigurationArgs{
/// 			AccountId:    pulumi.String("023e105f4ecef8ad9ca31a8372d0c353"),
/// 			ScansEnabled: pulumi.Bool(true),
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
/// resource "cloudflare_security_insights_configuration" "example_security_insights_configuration" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   account_id    = "023e105f4ecef8ad9ca31a8372d0c353"
///   scans_enabled = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.SecurityInsightsConfiguration;
/// import com.pulumi.cloudflare.SecurityInsightsConfigurationArgs;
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
///         var exampleSecurityInsightsConfiguration = new SecurityInsightsConfiguration("exampleSecurityInsightsConfiguration", SecurityInsightsConfigurationArgs.builder()
///             .accountId("023e105f4ecef8ad9ca31a8372d0c353")
///             .scansEnabled(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleSecurityInsightsConfiguration:
///     type: cloudflare:SecurityInsightsConfiguration
///     name: example_security_insights_configuration
///     properties:
///       accountId: 023e105f4ecef8ad9ca31a8372d0c353
///       scansEnabled: true
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/securityInsightsConfiguration:SecurityInsightsConfiguration example '<account_id>'
/// ```
class SecurityInsightsConfiguration extends pulumi.CustomResource {
  /// Identifier.
  late final pulumi.Output<String> accountId;
  /// Enable or disable scans for the account.
  late final pulumi.Output<bool> scansEnabled;

  /// Creates a new [SecurityInsightsConfiguration].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SecurityInsightsConfiguration]. {@macro pulumi_index_security_insights_configuration_security_insights_configuration_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SecurityInsightsConfiguration(
    String name, {
    SecurityInsightsConfigurationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/securityInsightsConfiguration:SecurityInsightsConfiguration',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
        ) {
    accountId = registerOutput<String>('accountId');
    scansEnabled = registerOutput<bool>('scansEnabled');
  }

  /// Gets an existing [SecurityInsightsConfiguration] resource's state with the given [name] and [id].
  static SecurityInsightsConfiguration get(
    String name,
    pulumi.Input<String> id, {
    SecurityInsightsConfigurationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return SecurityInsightsConfiguration._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  SecurityInsightsConfiguration._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/securityInsightsConfiguration:SecurityInsightsConfiguration',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    accountId = registerOutput<String>('accountId');
    scansEnabled = registerOutput<bool>('scansEnabled');
  }

  /// Creates a typed reference to an existing [SecurityInsightsConfiguration] resource.
  SecurityInsightsConfiguration.reference(String urn)
    : super(
        'cloudflare:index/securityInsightsConfiguration:SecurityInsightsConfiguration',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String>('accountId');
    scansEnabled = registerOutput<bool>('scansEnabled');
  }
}
