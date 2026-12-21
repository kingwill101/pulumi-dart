import 'package:pulumi/pulumi.dart' as pulumi;
import 'encryption_by_default_args.dart';
import 'encryption_by_default_state.dart';

/// Provides a resource to manage whether default EBS encryption is enabled for your AWS account in the current AWS region. To manage the default KMS key for the region, see the `aws.ebs.DefaultKmsKey` resource.
///
/// &gt; **NOTE:** Removing this resource disables default EBS encryption.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ebs.EncryptionByDefault("example", {enabled: true});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ebs.EncryptionByDefault("example", enabled=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ebs.EncryptionByDefault("example", new()
///     {
///         Enabled = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ebs"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ebs.NewEncryptionByDefault(ctx, "example", &ebs.EncryptionByDefaultArgs{
/// 			Enabled: pulumi.Bool(true),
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
/// resource "aws_ebs_encryption_by_default" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   enabled = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ebs.EncryptionByDefault;
/// import com.pulumi.aws.ebs.EncryptionByDefaultArgs;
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
///         var example = new EncryptionByDefault("example", EncryptionByDefaultArgs.builder()
///             .enabled(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ebs:EncryptionByDefault
///     properties:
///       enabled: true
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
/// Using `pulumi import`, import the default EBS encryption state. For example:
///
/// ```sh
/// $ pulumi import aws:ebs/encryptionByDefault:EncryptionByDefault example default
/// ```
class EncryptionByDefault extends pulumi.CustomResource {
  /// Whether or not default EBS encryption is enabled. Valid values are `true` or `false`. Defaults to `true`.
  late final pulumi.Output<bool?> enabled;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Creates a new [EncryptionByDefault].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EncryptionByDefault]. {@macro pulumi_ebs_encryption_by_default_encryption_by_default_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EncryptionByDefault(
    String name, {
    EncryptionByDefaultArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ebs/encryptionByDefault:EncryptionByDefault',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    enabled = registerOutput<bool?>('enabled');
    region = registerOutput<String>('region');
  }

  /// Gets an existing [EncryptionByDefault] resource's state with the given [name] and [id].
  static EncryptionByDefault get(
    String name,
    pulumi.Input<String> id, {
    EncryptionByDefaultState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return EncryptionByDefault._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  EncryptionByDefault._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ebs/encryptionByDefault:EncryptionByDefault',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    enabled = registerOutput<bool?>('enabled');
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [EncryptionByDefault] resource.
  EncryptionByDefault.reference(String urn)
    : super(
        'aws:ebs/encryptionByDefault:EncryptionByDefault',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    enabled = registerOutput<bool?>('enabled');
    region = registerOutput<String>('region');
  }
}
