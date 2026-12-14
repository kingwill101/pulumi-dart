import 'package:pulumi/pulumi.dart' as pulumi;
import 'smsvoicev2_account_default_protect_configuration_args.dart';
import 'smsvoicev2_account_default_protect_configuration_state.dart';

/// Manages the AWS End User Messaging SMS account default protect configuration. AWS applies the account default's country rules to every message that doesn't specify another protect configuration, including messages sent through Amazon SNS and Amazon Cognito.
///
/// &gt; **Note:** An account has one default protect configuration per Region. Creating this resource replaces any existing account default, and destroying it leaves the account without one.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.pinpoint.Smsvoicev2ProtectConfiguration("example", {smsCountryRules: {
///     RU: "BLOCK",
/// }});
/// const exampleSmsvoicev2AccountDefaultProtectConfiguration = new aws.pinpoint.Smsvoicev2AccountDefaultProtectConfiguration("example", {protectConfigurationId: example.id});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.pinpoint.Smsvoicev2ProtectConfiguration("example", sms_country_rules={
///     "RU": "BLOCK",
/// })
/// example_smsvoicev2_account_default_protect_configuration = aws.pinpoint.Smsvoicev2AccountDefaultProtectConfiguration("example", protect_configuration_id=example.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Pinpoint.Smsvoicev2ProtectConfiguration("example", new()
///     {
///         SmsCountryRules =
///         {
///             { "RU", "BLOCK" },
///         },
///     });
///
///     var exampleSmsvoicev2AccountDefaultProtectConfiguration = new Aws.Pinpoint.Smsvoicev2AccountDefaultProtectConfiguration("example", new()
///     {
///         ProtectConfigurationId = example.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/pinpoint"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := pinpoint.NewSmsvoicev2ProtectConfiguration(ctx, "example", &pinpoint.Smsvoicev2ProtectConfigurationArgs{
/// 			SmsCountryRules: pulumi.StringMap{
/// 				"RU": pulumi.String("BLOCK"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = pinpoint.NewSmsvoicev2AccountDefaultProtectConfiguration(ctx, "example", &pinpoint.Smsvoicev2AccountDefaultProtectConfigurationArgs{
/// 			ProtectConfigurationId: example.ID(),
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
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_pinpoint_smsvoicev2_protect_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   sms_country_rules = {
///     "RU" = "BLOCK"
///   }
/// }
/// resource "aws_pinpoint_smsvoicev2_account_default_protect_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   protect_configuration_id = aws_pinpoint_smsvoicev2_protect_configuration.example.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfiguration;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfigurationArgs;
/// import com.pulumi.aws.pinpoint.Smsvoicev2AccountDefaultProtectConfiguration;
/// import com.pulumi.aws.pinpoint.Smsvoicev2AccountDefaultProtectConfigurationArgs;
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
///         var example = new Smsvoicev2ProtectConfiguration("example", Smsvoicev2ProtectConfigurationArgs.builder()
///             .smsCountryRules(Map.of("RU", "BLOCK"))
///             .build());
///
///         var exampleSmsvoicev2AccountDefaultProtectConfiguration = new Smsvoicev2AccountDefaultProtectConfiguration("exampleSmsvoicev2AccountDefaultProtectConfiguration", Smsvoicev2AccountDefaultProtectConfigurationArgs.builder()
///             .protectConfigurationId(example.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:pinpoint:Smsvoicev2ProtectConfiguration
///     properties:
///       smsCountryRules:
///         RU: BLOCK
///   exampleSmsvoicev2AccountDefaultProtectConfiguration:
///     type: aws:pinpoint:Smsvoicev2AccountDefaultProtectConfiguration
///     name: example
///     properties:
///       protectConfigurationId: ${example.id}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import the AWS End User Messaging SMS account default protect configuration using the Region. For example:
///
/// ```sh
/// $ pulumi import aws:pinpoint/smsvoicev2AccountDefaultProtectConfiguration:Smsvoicev2AccountDefaultProtectConfiguration example us-west-2
/// ```
class Smsvoicev2AccountDefaultProtectConfiguration extends pulumi.CustomResource {
  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> protectConfigurationId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** The `accountDefault` attribute of `aws.pinpoint.Smsvoicev2ProtectConfiguration` changes when this resource is applied, and Terraform shows the new value after the next refresh.
  late final pulumi.Output<String> region;

  /// Creates a new [Smsvoicev2AccountDefaultProtectConfiguration].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Smsvoicev2AccountDefaultProtectConfiguration]. {@macro pulumi_pinpoint_smsvoicev2_account_default_protect_configuration_smsvoicev2_account_default_protect_configuration_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Smsvoicev2AccountDefaultProtectConfiguration(
    String name, {
    Smsvoicev2AccountDefaultProtectConfigurationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:pinpoint/smsvoicev2AccountDefaultProtectConfiguration:Smsvoicev2AccountDefaultProtectConfiguration',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }

  /// Gets an existing [Smsvoicev2AccountDefaultProtectConfiguration] resource's state with the given [name] and [id].
  static Smsvoicev2AccountDefaultProtectConfiguration get(
    String name,
    pulumi.Input<String> id, {
    Smsvoicev2AccountDefaultProtectConfigurationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Smsvoicev2AccountDefaultProtectConfiguration._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Smsvoicev2AccountDefaultProtectConfiguration._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:pinpoint/smsvoicev2AccountDefaultProtectConfiguration:Smsvoicev2AccountDefaultProtectConfiguration',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [Smsvoicev2AccountDefaultProtectConfiguration] resource.
  Smsvoicev2AccountDefaultProtectConfiguration.reference(String urn)
    : super(
        'aws:pinpoint/smsvoicev2AccountDefaultProtectConfiguration:Smsvoicev2AccountDefaultProtectConfiguration',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }
}
