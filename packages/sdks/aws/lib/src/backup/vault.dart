import 'package:pulumi/pulumi.dart' as pulumi;

import 'vault_args.dart';
import 'vault_state.dart';

/// Provides an AWS Backup vault resource.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.backup.Vault("example", {
///     name: "example_backup_vault",
///     kmsKeyArn: exampleAwsKmsKey.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.backup.Vault("example",
///     name="example_backup_vault",
///     kms_key_arn=example_aws_kms_key["arn"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Backup.Vault("example", new()
///     {
///         Name = "example_backup_vault",
///         KmsKeyArn = exampleAwsKmsKey.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/backup"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := backup.NewVault(ctx, "example", &backup.VaultArgs{
/// 			Name:      pulumi.String("example_backup_vault"),
/// 			KmsKeyArn: pulumi.Any(exampleAwsKmsKey.Arn),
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
/// resource "aws_backup_vault" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "example_backup_vault"
///   kms_key_arn = exampleAwsKmsKey.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.backup.Vault;
/// import com.pulumi.aws.backup.VaultArgs;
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
///         var example = new Vault("example", VaultArgs.builder()
///             .name("example_backup_vault")
///             .kmsKeyArn(exampleAwsKmsKey.get("arn"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:backup:Vault
///     properties:
///       name: example_backup_vault
///       kmsKeyArn: ${exampleAwsKmsKey.arn}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `name` (String) Name of the backup vault.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import Backup vault using the `name`. For example:
///
/// ```sh
/// $ pulumi import aws:backup/vault:Vault test-vault TestVault
/// ```
class Vault extends pulumi.CustomResource {
  /// ARN of the vault.
  late final pulumi.Output<String> arn;

  /// Whether to delete all recovery points stored in the vault so that the vault can be destroyed without error. Default value: `false`.
  late final pulumi.Output<bool?> forceDestroy;

  /// Server-side encryption key that is used to protect your backups.
  late final pulumi.Output<String> kmsKeyArn;

  /// Name of the backup vault to create.
  late final pulumi.Output<String> name;

  /// Number of recovery points that are stored in a backup vault.
  late final pulumi.Output<int> recoveryPoints;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Metadata that you can assign to help organize the resources that you create. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [Vault].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Vault]. {@macro pulumi_backup_vault_vault_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Vault(String name, {VaultArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'aws:backup/vault:Vault',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
      ) {
    arn = registerOutput<String>('arn');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    kmsKeyArn = registerOutput<String>('kmsKeyArn');
    this.name = registerOutput<String>('name');
    recoveryPoints = registerOutput<int>('recoveryPoints');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [Vault] resource's state with the given [name] and [id].
  static Vault get(
    String name,
    pulumi.Input<String> id, {
    VaultState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Vault._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Vault._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:backup/vault:Vault',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    kmsKeyArn = registerOutput<String>('kmsKeyArn');
    this.name = registerOutput<String>('name');
    recoveryPoints = registerOutput<int>('recoveryPoints');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [Vault] resource.
  Vault.reference(String urn)
    : super(
        'aws:backup/vault:Vault',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    kmsKeyArn = registerOutput<String>('kmsKeyArn');
    name = registerOutput<String>('name');
    recoveryPoints = registerOutput<int>('recoveryPoints');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
