import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_suppression_attributes_args.dart';
import 'account_suppression_attributes_state.dart';

/// Manages AWS SESv2 (Simple Email V2) account-level suppression attributes.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.sesv2.AccountSuppressionAttributes("example", {suppressedReasons: ["COMPLAINT"]});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.sesv2.AccountSuppressionAttributes("example", suppressed_reasons=["COMPLAINT"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.SesV2.AccountSuppressionAttributes("example", new()
///     {
///         SuppressedReasons = new[]
///         {
///             "COMPLAINT",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sesv2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := sesv2.NewAccountSuppressionAttributes(ctx, "example", &sesv2.AccountSuppressionAttributesArgs{
/// 			SuppressedReasons: pulumi.StringArray{
/// 				pulumi.String("COMPLAINT"),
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
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_sesv2_account_suppression_attributes" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   suppressed_reasons = ["COMPLAINT"]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.sesv2.AccountSuppressionAttributes;
/// import com.pulumi.aws.sesv2.AccountSuppressionAttributesArgs;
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
///         var example = new AccountSuppressionAttributes("example", AccountSuppressionAttributesArgs.builder()
///             .suppressedReasons("COMPLAINT")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:sesv2:AccountSuppressionAttributes
///     properties:
///       suppressedReasons:
///         - COMPLAINT
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import account-level suppression attributes using the account ID. For example:
///
/// ```sh
/// $ pulumi import aws:sesv2/accountSuppressionAttributes:AccountSuppressionAttributes example 123456789012
/// ```
class AccountSuppressionAttributes extends pulumi.CustomResource {
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Reasons that email addresses are automatically added to the suppression list for your account. Valid values: `COMPLAINT`, `BOUNCE`.
  late final pulumi.Output<List<String>> suppressedReasons;

  /// Creates a new [AccountSuppressionAttributes].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AccountSuppressionAttributes]. {@macro pulumi_sesv2_account_suppression_attributes_account_suppression_attributes_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AccountSuppressionAttributes(
    String name, {
    AccountSuppressionAttributesArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:sesv2/accountSuppressionAttributes:AccountSuppressionAttributes',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    region = registerOutput<String>('region');
    suppressedReasons = registerOutput<List<String>>(
      'suppressedReasons',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [AccountSuppressionAttributes] resource's state with the given [name] and [id].
  static AccountSuppressionAttributes get(
    String name,
    pulumi.Input<String> id, {
    AccountSuppressionAttributesState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AccountSuppressionAttributes._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AccountSuppressionAttributes._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:sesv2/accountSuppressionAttributes:AccountSuppressionAttributes',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    region = registerOutput<String>('region');
    suppressedReasons = registerOutput<List<String>>(
      'suppressedReasons',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [AccountSuppressionAttributes] resource.
  AccountSuppressionAttributes.reference(String urn)
    : super(
        'aws:sesv2/accountSuppressionAttributes:AccountSuppressionAttributes',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    region = registerOutput<String>('region');
    suppressedReasons = registerOutput<List<String>>(
      'suppressedReasons',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
