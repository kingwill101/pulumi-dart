import 'package:pulumi/pulumi.dart' as pulumi;
import 'smsvoicev2_protect_configuration_association_args.dart';
import 'smsvoicev2_protect_configuration_association_state.dart';

/// Manages an AWS End User Messaging SMS Protect Configuration Association. The association applies a protect configuration's country rules to messages sent through a configuration set.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.pinpoint.Smsvoicev2ConfigurationSet("example", {name: "example"});
/// const exampleSmsvoicev2ProtectConfiguration = new aws.pinpoint.Smsvoicev2ProtectConfiguration("example", {smsCountryRules: {
///     RU: "BLOCK",
/// }});
/// const exampleSmsvoicev2ProtectConfigurationAssociation = new aws.pinpoint.Smsvoicev2ProtectConfigurationAssociation("example", {
///     configurationSetName: example.name,
///     protectConfigurationId: exampleSmsvoicev2ProtectConfiguration.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.pinpoint.Smsvoicev2ConfigurationSet("example", name="example")
/// example_smsvoicev2_protect_configuration = aws.pinpoint.Smsvoicev2ProtectConfiguration("example", sms_country_rules={
///     "RU": "BLOCK",
/// })
/// example_smsvoicev2_protect_configuration_association = aws.pinpoint.Smsvoicev2ProtectConfigurationAssociation("example",
///     configuration_set_name=example.name,
///     protect_configuration_id=example_smsvoicev2_protect_configuration.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Pinpoint.Smsvoicev2ConfigurationSet("example", new()
///     {
///         Name = "example",
///     });
///
///     var exampleSmsvoicev2ProtectConfiguration = new Aws.Pinpoint.Smsvoicev2ProtectConfiguration("example", new()
///     {
///         SmsCountryRules =
///         {
///             { "RU", "BLOCK" },
///         },
///     });
///
///     var exampleSmsvoicev2ProtectConfigurationAssociation = new Aws.Pinpoint.Smsvoicev2ProtectConfigurationAssociation("example", new()
///     {
///         ConfigurationSetName = example.Name,
///         ProtectConfigurationId = exampleSmsvoicev2ProtectConfiguration.Id,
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
/// 		example, err := pinpoint.NewSmsvoicev2ConfigurationSet(ctx, "example", &pinpoint.Smsvoicev2ConfigurationSetArgs{
/// 			Name: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleSmsvoicev2ProtectConfiguration, err := pinpoint.NewSmsvoicev2ProtectConfiguration(ctx, "example", &pinpoint.Smsvoicev2ProtectConfigurationArgs{
/// 			SmsCountryRules: pulumi.StringMap{
/// 				"RU": pulumi.String("BLOCK"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = pinpoint.NewSmsvoicev2ProtectConfigurationAssociation(ctx, "example", &pinpoint.Smsvoicev2ProtectConfigurationAssociationArgs{
/// 			ConfigurationSetName:   example.Name,
/// 			ProtectConfigurationId: exampleSmsvoicev2ProtectConfiguration.ID(),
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
/// resource "aws_pinpoint_smsvoicev2_configuration_set" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "example"
/// }
/// resource "aws_pinpoint_smsvoicev2_protect_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   sms_country_rules = {
///     "RU" = "BLOCK"
///   }
/// }
/// resource "aws_pinpoint_smsvoicev2_protect_configuration_association" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   configuration_set_name   = aws_pinpoint_smsvoicev2_configuration_set.example.name
///   protect_configuration_id = aws_pinpoint_smsvoicev2_protect_configuration.example.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ConfigurationSet;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ConfigurationSetArgs;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfiguration;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfigurationArgs;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfigurationAssociation;
/// import com.pulumi.aws.pinpoint.Smsvoicev2ProtectConfigurationAssociationArgs;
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
///         var example = new Smsvoicev2ConfigurationSet("example", Smsvoicev2ConfigurationSetArgs.builder()
///             .name("example")
///             .build());
///
///         var exampleSmsvoicev2ProtectConfiguration = new Smsvoicev2ProtectConfiguration("exampleSmsvoicev2ProtectConfiguration", Smsvoicev2ProtectConfigurationArgs.builder()
///             .smsCountryRules(Map.of("RU", "BLOCK"))
///             .build());
///
///         var exampleSmsvoicev2ProtectConfigurationAssociation = new Smsvoicev2ProtectConfigurationAssociation("exampleSmsvoicev2ProtectConfigurationAssociation", Smsvoicev2ProtectConfigurationAssociationArgs.builder()
///             .configurationSetName(example.name())
///             .protectConfigurationId(exampleSmsvoicev2ProtectConfiguration.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:pinpoint:Smsvoicev2ConfigurationSet
///     properties:
///       name: example
///   exampleSmsvoicev2ProtectConfiguration:
///     type: aws:pinpoint:Smsvoicev2ProtectConfiguration
///     name: example
///     properties:
///       smsCountryRules:
///         RU: BLOCK
///   exampleSmsvoicev2ProtectConfigurationAssociation:
///     type: aws:pinpoint:Smsvoicev2ProtectConfigurationAssociation
///     name: example
///     properties:
///       configurationSetName: ${example.name}
///       protectConfigurationId: ${exampleSmsvoicev2ProtectConfiguration.id}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `configurationSetName` - (String) Name of the configuration set.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import an AWS End User Messaging SMS Protect Configuration Association using the `configurationSetName`. For example:
///
/// ```sh
/// $ pulumi import aws:pinpoint/smsvoicev2ProtectConfigurationAssociation:Smsvoicev2ProtectConfigurationAssociation example example
/// ```
class Smsvoicev2ProtectConfigurationAssociation extends pulumi.CustomResource {
  /// Name of the configuration set.
  late final pulumi.Output<String> configurationSetName;
  /// ID of the protect configuration.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> protectConfigurationId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **Note:** A configuration set can have only one protect configuration. Creating this resource for a configuration set that already has a protect configuration replaces it.
  late final pulumi.Output<String> region;

  /// Creates a new [Smsvoicev2ProtectConfigurationAssociation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Smsvoicev2ProtectConfigurationAssociation]. {@macro pulumi_pinpoint_smsvoicev2_protect_configuration_association_smsvoicev2_protect_configuration_association_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Smsvoicev2ProtectConfigurationAssociation(
    String name, {
    Smsvoicev2ProtectConfigurationAssociationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:pinpoint/smsvoicev2ProtectConfigurationAssociation:Smsvoicev2ProtectConfigurationAssociation',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    configurationSetName = registerOutput<String>('configurationSetName');
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }

  /// Gets an existing [Smsvoicev2ProtectConfigurationAssociation] resource's state with the given [name] and [id].
  static Smsvoicev2ProtectConfigurationAssociation get(
    String name,
    pulumi.Input<String> id, {
    Smsvoicev2ProtectConfigurationAssociationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Smsvoicev2ProtectConfigurationAssociation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Smsvoicev2ProtectConfigurationAssociation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:pinpoint/smsvoicev2ProtectConfigurationAssociation:Smsvoicev2ProtectConfigurationAssociation',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    configurationSetName = registerOutput<String>('configurationSetName');
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [Smsvoicev2ProtectConfigurationAssociation] resource.
  Smsvoicev2ProtectConfigurationAssociation.reference(String urn)
    : super(
        'aws:pinpoint/smsvoicev2ProtectConfigurationAssociation:Smsvoicev2ProtectConfigurationAssociation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    configurationSetName = registerOutput<String>('configurationSetName');
    protectConfigurationId = registerOutput<String>('protectConfigurationId');
    region = registerOutput<String>('region');
  }
}
