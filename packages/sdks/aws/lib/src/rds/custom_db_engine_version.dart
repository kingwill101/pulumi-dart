import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_db_engine_version_args.dart';
import 'custom_db_engine_version_state.dart';

/// Provides an custom engine version (CEV) resource for Amazon RDS Custom. For additional information, see [Working with CEVs for RDS Custom for Oracle](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev.html) and [Working with CEVs for RDS Custom for SQL Server](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev-sqlserver.html) in the the [RDS User Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Welcome.html).
///
/// ## Example Usage
///
/// ### RDS Custom for Oracle Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.kms.Key("example", {description: "KMS symmetric key for RDS Custom for Oracle"});
/// const exampleCustomDbEngineVersion = new aws.rds.CustomDbEngineVersion("example", {
///     databaseInstallationFilesS3BucketName: "DOC-EXAMPLE-BUCKET",
///     databaseInstallationFilesS3Prefix: "1915_GI/",
///     engine: "custom-oracle-ee-cdb",
///     engineVersion: "19.cdb_cev1",
///     kmsKeyId: example.arn,
///     manifest: `  {
/// \\t\\"databaseInstallationFileNames\\":[\\"V982063-01.zip\\"]
///   }
/// `,
///     tags: {
///         Name: "example",
///         Key: "value",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.kms.Key("example", description="KMS symmetric key for RDS Custom for Oracle")
/// example_custom_db_engine_version = aws.rds.CustomDbEngineVersion("example",
///     database_installation_files_s3_bucket_name="DOC-EXAMPLE-BUCKET",
///     database_installation_files_s3_prefix="1915_GI/",
///     engine="custom-oracle-ee-cdb",
///     engine_version="19.cdb_cev1",
///     kms_key_id=example.arn,
///     manifest="""  {
/// \t\"databaseInstallationFileNames\":[\"V982063-01.zip\"]
///   }
/// """,
///     tags={
///         "Name": "example",
///         "Key": "value",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Kms.Key("example", new()
///     {
///         Description = "KMS symmetric key for RDS Custom for Oracle",
///     });
///
///     var exampleCustomDbEngineVersion = new Aws.Rds.CustomDbEngineVersion("example", new()
///     {
///         DatabaseInstallationFilesS3BucketName = "DOC-EXAMPLE-BUCKET",
///         DatabaseInstallationFilesS3Prefix = "1915_GI/",
///         Engine = "custom-oracle-ee-cdb",
///         EngineVersion = "19.cdb_cev1",
///         KmsKeyId = example.Arn,
///         Manifest = @"  {
/// \t\""databaseInstallationFileNames\"":[\""V982063-01.zip\""]
///   }
/// ",
///         Tags =
///         {
///             { "Name", "example" },
///             { "Key", "value" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/kms"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := kms.NewKey(ctx, "example", &kms.KeyArgs{
/// 			Description: pulumi.String("KMS symmetric key for RDS Custom for Oracle"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = rds.NewCustomDbEngineVersion(ctx, "example", &rds.CustomDbEngineVersionArgs{
/// 			DatabaseInstallationFilesS3BucketName: pulumi.String("DOC-EXAMPLE-BUCKET"),
/// 			DatabaseInstallationFilesS3Prefix:     pulumi.String("1915_GI/"),
/// 			Engine:                                pulumi.String("custom-oracle-ee-cdb"),
/// 			EngineVersion:                         pulumi.String("19.cdb_cev1"),
/// 			KmsKeyId:                              example.Arn,
/// 			Manifest:                              pulumi.String("  {\n\\t\\\"databaseInstallationFileNames\\\":[\\\"V982063-01.zip\\\"]\n  }\n"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("example"),
/// 				"Key":  pulumi.String("value"),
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
/// resource "aws_kms_key" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   description = "KMS symmetric key for RDS Custom for Oracle"
/// }
/// resource "aws_rds_custom_db_engine_version" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   database_installation_files_s3_bucket_name = "DOC-EXAMPLE-BUCKET"
///   database_installation_files_s3_prefix      = "1915_GI/"
///   engine                                     = "custom-oracle-ee-cdb"
///   engine_version                             = "19.cdb_cev1"
///   kms_key_id                                 = aws_kms_key.example.arn
///   manifest                                   = <<JSON
///   {
/// \t\"databaseInstallationFileNames\":[\"V982063-01.zip\"]
///   }
/// JSON
///
///   tags = {
///     "Name" = "example"
///     "Key"  = "value"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.kms.Key;
/// import com.pulumi.aws.kms.KeyArgs;
/// import com.pulumi.aws.rds.CustomDbEngineVersion;
/// import com.pulumi.aws.rds.CustomDbEngineVersionArgs;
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
///         var example = new Key("example", KeyArgs.builder()
///             .description("KMS symmetric key for RDS Custom for Oracle")
///             .build());
///
///         var exampleCustomDbEngineVersion = new CustomDbEngineVersion("exampleCustomDbEngineVersion", CustomDbEngineVersionArgs.builder()
///             .databaseInstallationFilesS3BucketName("DOC-EXAMPLE-BUCKET")
///             .databaseInstallationFilesS3Prefix("1915_GI/")
///             .engine("custom-oracle-ee-cdb")
///             .engineVersion("19.cdb_cev1")
///             .kmsKeyId(example.arn())
///             .manifest("""
///   {
/// \t\"databaseInstallationFileNames\":[\"V982063-01.zip\"]
///   }
///             """)
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "example"),
///                 Map.entry("Key", "value")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:kms:Key
///     properties:
///       description: KMS symmetric key for RDS Custom for Oracle
///   exampleCustomDbEngineVersion:
///     type: aws:rds:CustomDbEngineVersion
///     name: example
///     properties:
///       databaseInstallationFilesS3BucketName: DOC-EXAMPLE-BUCKET
///       databaseInstallationFilesS3Prefix: 1915_GI/
///       engine: custom-oracle-ee-cdb
///       engineVersion: 19.cdb_cev1
///       kmsKeyId: ${example.arn}
///       manifest: |2
///           {
///         \t\"databaseInstallationFileNames\":[\"V982063-01.zip\"]
///           }
///       tags:
///         Name: example
///         Key: value
/// ```
///
///
/// ### RDS Custom for Oracle External Manifest Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
/// import * as std from "@pulumi/std";
///
/// const example = new aws.kms.Key("example", {description: "KMS symmetric key for RDS Custom for Oracle"});
/// const exampleCustomDbEngineVersion = new aws.rds.CustomDbEngineVersion("example", {
///     databaseInstallationFilesS3BucketName: "DOC-EXAMPLE-BUCKET",
///     databaseInstallationFilesS3Prefix: "1915_GI/",
///     engine: "custom-oracle-ee-cdb",
///     engineVersion: "19.cdb_cev1",
///     kmsKeyId: example.arn,
///     filename: "manifest_1915_GI.json",
///     manifestHash: std.filebase64sha256({
///         input: json,
///     }).then(invoke => invoke.result),
///     tags: {
///         Name: "example",
///         Key: "value",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
/// import pulumi_std as std
///
/// example = aws.kms.Key("example", description="KMS symmetric key for RDS Custom for Oracle")
/// example_custom_db_engine_version = aws.rds.CustomDbEngineVersion("example",
///     database_installation_files_s3_bucket_name="DOC-EXAMPLE-BUCKET",
///     database_installation_files_s3_prefix="1915_GI/",
///     engine="custom-oracle-ee-cdb",
///     engine_version="19.cdb_cev1",
///     kms_key_id=example.arn,
///     filename="manifest_1915_GI.json",
///     manifest_hash=std.filebase64sha256(input=json).result,
///     tags={
///         "Name": "example",
///         "Key": "value",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
/// using Std = Pulumi.Std;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Kms.Key("example", new()
///     {
///         Description = "KMS symmetric key for RDS Custom for Oracle",
///     });
///
///     var exampleCustomDbEngineVersion = new Aws.Rds.CustomDbEngineVersion("example", new()
///     {
///         DatabaseInstallationFilesS3BucketName = "DOC-EXAMPLE-BUCKET",
///         DatabaseInstallationFilesS3Prefix = "1915_GI/",
///         Engine = "custom-oracle-ee-cdb",
///         EngineVersion = "19.cdb_cev1",
///         KmsKeyId = example.Arn,
///         Filename = "manifest_1915_GI.json",
///         ManifestHash = Std.Filebase64sha256.Invoke(new()
///         {
///             Input = json,
///         }).Apply(invoke => invoke.Result),
///         Tags =
///         {
///             { "Name", "example" },
///             { "Key", "value" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/kms"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi-std/sdk/go/std"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := kms.NewKey(ctx, "example", &kms.KeyArgs{
/// 			Description: pulumi.String("KMS symmetric key for RDS Custom for Oracle"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		invokeFilebase64sha256, err := std.Filebase64sha256(ctx, &std.Filebase64sha256Args{
/// 			Input: json,
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = rds.NewCustomDbEngineVersion(ctx, "example", &rds.CustomDbEngineVersionArgs{
/// 			DatabaseInstallationFilesS3BucketName: pulumi.String("DOC-EXAMPLE-BUCKET"),
/// 			DatabaseInstallationFilesS3Prefix:     pulumi.String("1915_GI/"),
/// 			Engine:                                pulumi.String("custom-oracle-ee-cdb"),
/// 			EngineVersion:                         pulumi.String("19.cdb_cev1"),
/// 			KmsKeyId:                              example.Arn,
/// 			Filename:                              pulumi.String("manifest_1915_GI.json"),
/// 			ManifestHash:                          pulumi.String(invokeFilebase64sha256.Result),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("example"),
/// 				"Key":  pulumi.String("value"),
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
///     std = {
///       source = "pulumi/std"
///     }
///   }
/// }
///
/// resource "aws_kms_key" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   description = "KMS symmetric key for RDS Custom for Oracle"
/// }
/// resource "aws_rds_custom_db_engine_version" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   database_installation_files_s3_bucket_name = "DOC-EXAMPLE-BUCKET"
///   database_installation_files_s3_prefix      = "1915_GI/"
///   engine                                     = "custom-oracle-ee-cdb"
///   engine_version                             = "19.cdb_cev1"
///   kms_key_id                                 = aws_kms_key.example.arn
///   filename                                   = "manifest_1915_GI.json"
///   manifest_hash                              = filebase64sha256(json)
///   tags = {
///     "Name" = "example"
///     "Key"  = "value"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.kms.Key;
/// import com.pulumi.aws.kms.KeyArgs;
/// import com.pulumi.aws.rds.CustomDbEngineVersion;
/// import com.pulumi.aws.rds.CustomDbEngineVersionArgs;
/// import com.pulumi.std.StdFunctions;
/// import com.pulumi.std.inputs.Filebase64sha256Args;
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
///         var example = new Key("example", KeyArgs.builder()
///             .description("KMS symmetric key for RDS Custom for Oracle")
///             .build());
///
///         var exampleCustomDbEngineVersion = new CustomDbEngineVersion("exampleCustomDbEngineVersion", CustomDbEngineVersionArgs.builder()
///             .databaseInstallationFilesS3BucketName("DOC-EXAMPLE-BUCKET")
///             .databaseInstallationFilesS3Prefix("1915_GI/")
///             .engine("custom-oracle-ee-cdb")
///             .engineVersion("19.cdb_cev1")
///             .kmsKeyId(example.arn())
///             .filename("manifest_1915_GI.json")
///             .manifestHash(StdFunctions.filebase64sha256(Filebase64sha256Args.builder()
///                 .input(json)
///                 .build()).result())
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "example"),
///                 Map.entry("Key", "value")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:kms:Key
///     properties:
///       description: KMS symmetric key for RDS Custom for Oracle
///   exampleCustomDbEngineVersion:
///     type: aws:rds:CustomDbEngineVersion
///     name: example
///     properties:
///       databaseInstallationFilesS3BucketName: DOC-EXAMPLE-BUCKET
///       databaseInstallationFilesS3Prefix: 1915_GI/
///       engine: custom-oracle-ee-cdb
///       engineVersion: 19.cdb_cev1
///       kmsKeyId: ${example.arn}
///       filename: manifest_1915_GI.json
///       manifestHash:
///         fn::invoke:
///           function: std:filebase64sha256
///           arguments:
///             input: ${json}
///           return: result
///       tags:
///         Name: example
///         Key: value
/// ```
///
///
/// ### RDS Custom for SQL Server Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// // CEV creation requires an AMI owned by the operator
/// const test = new aws.rds.CustomDbEngineVersion("test", {
///     engine: "custom-sqlserver-se",
///     engineVersion: "15.00.4249.2.cev-1",
///     sourceImageId: "ami-0aa12345678a12ab1",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// # CEV creation requires an AMI owned by the operator
/// test = aws.rds.CustomDbEngineVersion("test",
///     engine="custom-sqlserver-se",
///     engine_version="15.00.4249.2.cev-1",
///     source_image_id="ami-0aa12345678a12ab1")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     // CEV creation requires an AMI owned by the operator
///     var test = new Aws.Rds.CustomDbEngineVersion("test", new()
///     {
///         Engine = "custom-sqlserver-se",
///         EngineVersion = "15.00.4249.2.cev-1",
///         SourceImageId = "ami-0aa12345678a12ab1",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		// CEV creation requires an AMI owned by the operator
/// 		_, err := rds.NewCustomDbEngineVersion(ctx, "test", &rds.CustomDbEngineVersionArgs{
/// 			Engine:        pulumi.String("custom-sqlserver-se"),
/// 			EngineVersion: pulumi.String("15.00.4249.2.cev-1"),
/// 			SourceImageId: pulumi.String("ami-0aa12345678a12ab1"),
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
/// # CEV creation requires an AMI owned by the operator
/// resource "aws_rds_custom_db_engine_version" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   engine          = "custom-sqlserver-se"
///   engine_version  = "15.00.4249.2.cev-1"
///   source_image_id = "ami-0aa12345678a12ab1"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.rds.CustomDbEngineVersion;
/// import com.pulumi.aws.rds.CustomDbEngineVersionArgs;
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
///         // CEV creation requires an AMI owned by the operator
///         var test = new CustomDbEngineVersion("test", CustomDbEngineVersionArgs.builder()
///             .engine("custom-sqlserver-se")
///             .engineVersion("15.00.4249.2.cev-1")
///             .sourceImageId("ami-0aa12345678a12ab1")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   # CEV creation requires an AMI owned by the operator
///   test:
///     type: aws:rds:CustomDbEngineVersion
///     properties:
///       engine: custom-sqlserver-se
///       engineVersion: 15.00.4249.2.cev-1
///       sourceImageId: ami-0aa12345678a12ab1
/// ```
///
///
/// ### RDS Custom for SQL Server Usage with AMI from another region
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2.AmiCopy("example", {
///     name: "sqlserver-se-2019-15.00.4249.2",
///     description: "A copy of ami-xxxxxxxx",
///     sourceAmiId: "ami-xxxxxxxx",
///     sourceAmiRegion: "us-east-1",
/// });
/// // CEV creation requires an AMI owned by the operator
/// const test = new aws.rds.CustomDbEngineVersion("test", {
///     engine: "custom-sqlserver-se",
///     engineVersion: "15.00.4249.2.cev-1",
///     sourceImageId: example.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.AmiCopy("example",
///     name="sqlserver-se-2019-15.00.4249.2",
///     description="A copy of ami-xxxxxxxx",
///     source_ami_id="ami-xxxxxxxx",
///     source_ami_region="us-east-1")
/// # CEV creation requires an AMI owned by the operator
/// test = aws.rds.CustomDbEngineVersion("test",
///     engine="custom-sqlserver-se",
///     engine_version="15.00.4249.2.cev-1",
///     source_image_id=example.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2.AmiCopy("example", new()
///     {
///         Name = "sqlserver-se-2019-15.00.4249.2",
///         Description = "A copy of ami-xxxxxxxx",
///         SourceAmiId = "ami-xxxxxxxx",
///         SourceAmiRegion = "us-east-1",
///     });
///
///     // CEV creation requires an AMI owned by the operator
///     var test = new Aws.Rds.CustomDbEngineVersion("test", new()
///     {
///         Engine = "custom-sqlserver-se",
///         EngineVersion = "15.00.4249.2.cev-1",
///         SourceImageId = example.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := ec2.NewAmiCopy(ctx, "example", &ec2.AmiCopyArgs{
/// 			Name:            pulumi.String("sqlserver-se-2019-15.00.4249.2"),
/// 			Description:     pulumi.String("A copy of ami-xxxxxxxx"),
/// 			SourceAmiId:     pulumi.String("ami-xxxxxxxx"),
/// 			SourceAmiRegion: pulumi.String("us-east-1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// CEV creation requires an AMI owned by the operator
/// 		_, err = rds.NewCustomDbEngineVersion(ctx, "test", &rds.CustomDbEngineVersionArgs{
/// 			Engine:        pulumi.String("custom-sqlserver-se"),
/// 			EngineVersion: pulumi.String("15.00.4249.2.cev-1"),
/// 			SourceImageId: example.ID(),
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
/// resource "aws_ec2_ami_copy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name              = "sqlserver-se-2019-15.00.4249.2"
///   description       = "A copy of ami-xxxxxxxx"
///   source_ami_id     = "ami-xxxxxxxx"
///   source_ami_region = "us-east-1"
/// }
/// # CEV creation requires an AMI owned by the operator
/// resource "aws_rds_custom_db_engine_version" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   engine          = "custom-sqlserver-se"
///   engine_version  = "15.00.4249.2.cev-1"
///   source_image_id = aws_ec2_ami_copy.example.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.AmiCopy;
/// import com.pulumi.aws.ec2.AmiCopyArgs;
/// import com.pulumi.aws.rds.CustomDbEngineVersion;
/// import com.pulumi.aws.rds.CustomDbEngineVersionArgs;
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
///         var example = new AmiCopy("example", AmiCopyArgs.builder()
///             .name("sqlserver-se-2019-15.00.4249.2")
///             .description("A copy of ami-xxxxxxxx")
///             .sourceAmiId("ami-xxxxxxxx")
///             .sourceAmiRegion("us-east-1")
///             .build());
///
///         // CEV creation requires an AMI owned by the operator
///         var test = new CustomDbEngineVersion("test", CustomDbEngineVersionArgs.builder()
///             .engine("custom-sqlserver-se")
///             .engineVersion("15.00.4249.2.cev-1")
///             .sourceImageId(example.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:AmiCopy
///     properties:
///       name: sqlserver-se-2019-15.00.4249.2
///       description: A copy of ami-xxxxxxxx
///       sourceAmiId: ami-xxxxxxxx
///       sourceAmiRegion: us-east-1
///   # CEV creation requires an AMI owned by the operator
///   test:
///     type: aws:rds:CustomDbEngineVersion
///     properties:
///       engine: custom-sqlserver-se
///       engineVersion: 15.00.4249.2.cev-1
///       sourceImageId: ${example.id}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import custom engine versions for Amazon RDS custom using the `engine` and `engineVersion` separated by a colon (`:`). For example:
///
/// ```sh
/// $ pulumi import aws:rds/customDbEngineVersion:CustomDbEngineVersion example custom-oracle-ee-cdb:19.cdb_cev1
/// ```
class CustomDbEngineVersion extends pulumi.CustomResource {
  /// ARN for the custom engine version.
  late final pulumi.Output<String> arn;

  /// Date and time that the CEV was created.
  late final pulumi.Output<String> createTime;

  /// Name of the Amazon S3 bucket that contains the database installation files.
  late final pulumi.Output<String?> databaseInstallationFilesS3BucketName;

  /// Prefix for the Amazon S3 bucket that contains the database installation files.
  late final pulumi.Output<String?> databaseInstallationFilesS3Prefix;

  /// Name of the DB parameter group family for the CEV.
  late final pulumi.Output<String> dbParameterGroupFamily;

  /// Description of the CEV.
  late final pulumi.Output<String?> description;

  /// Name of the database engine. Valid values are `custom-oracle*`, `custom-sqlserver*`.
  late final pulumi.Output<String> engine;

  /// Version of the database engine.
  late final pulumi.Output<String> engineVersion;

  /// Name of the manifest file within the local filesystem. Conflicts with `manifest`.
  late final pulumi.Output<String?> filename;

  /// ID of the AMI that was created with the CEV.
  late final pulumi.Output<String> imageId;

  /// ARN of the AWS KMS key that is used to encrypt the database installation files. Required for RDS Custom for Oracle.
  late final pulumi.Output<String> kmsKeyId;

  /// Major version of the database engine.
  late final pulumi.Output<String> majorEngineVersion;

  /// Manifest file, in JSON format, that contains the list of database installation files. Conflicts with `filename`.
  late final pulumi.Output<String?> manifest;

  /// Returned manifest file, in JSON format, service generated and often different from input `manifest`.
  late final pulumi.Output<String> manifestComputed;

  /// Triggers updates. Must be set to a base64-encoded SHA256 hash of the manifest source specified with `filename`. The usual way to set this is filebase64sha256("manifest.json") where "manifest.json" is the local filename of the manifest source.
  late final pulumi.Output<String?> manifestHash;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ID of the AMI to create the CEV from. Required for RDS Custom for SQL Server. For RDS Custom for Oracle, you can specify an AMI ID that was used in a different Oracle CEV.
  late final pulumi.Output<String?> sourceImageId;

  /// Status of the CEV. Valid values are `available`, `inactive`, `inactive-except-restore`.
  late final pulumi.Output<String> status;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [CustomDbEngineVersion].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CustomDbEngineVersion]. {@macro pulumi_rds_custom_db_engine_version_custom_db_engine_version_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CustomDbEngineVersion(
    String name, {
    CustomDbEngineVersionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:rds/customDbEngineVersion:CustomDbEngineVersion',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    createTime = registerOutput<String>('createTime');
    databaseInstallationFilesS3BucketName = registerOutput<String?>(
      'databaseInstallationFilesS3BucketName',
    );
    databaseInstallationFilesS3Prefix = registerOutput<String?>(
      'databaseInstallationFilesS3Prefix',
    );
    dbParameterGroupFamily = registerOutput<String>('dbParameterGroupFamily');
    description = registerOutput<String?>('description');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    filename = registerOutput<String?>('filename');
    imageId = registerOutput<String>('imageId');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    majorEngineVersion = registerOutput<String>('majorEngineVersion');
    manifest = registerOutput<String?>('manifest');
    manifestComputed = registerOutput<String>('manifestComputed');
    manifestHash = registerOutput<String?>('manifestHash');
    region = registerOutput<String>('region');
    sourceImageId = registerOutput<String?>('sourceImageId');
    status = registerOutput<String>('status');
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

  /// Gets an existing [CustomDbEngineVersion] resource's state with the given [name] and [id].
  static CustomDbEngineVersion get(
    String name,
    pulumi.Input<String> id, {
    CustomDbEngineVersionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CustomDbEngineVersion._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CustomDbEngineVersion._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:rds/customDbEngineVersion:CustomDbEngineVersion',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    createTime = registerOutput<String>('createTime');
    databaseInstallationFilesS3BucketName = registerOutput<String?>(
      'databaseInstallationFilesS3BucketName',
    );
    databaseInstallationFilesS3Prefix = registerOutput<String?>(
      'databaseInstallationFilesS3Prefix',
    );
    dbParameterGroupFamily = registerOutput<String>('dbParameterGroupFamily');
    description = registerOutput<String?>('description');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    filename = registerOutput<String?>('filename');
    imageId = registerOutput<String>('imageId');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    majorEngineVersion = registerOutput<String>('majorEngineVersion');
    manifest = registerOutput<String?>('manifest');
    manifestComputed = registerOutput<String>('manifestComputed');
    manifestHash = registerOutput<String?>('manifestHash');
    region = registerOutput<String>('region');
    sourceImageId = registerOutput<String?>('sourceImageId');
    status = registerOutput<String>('status');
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

  /// Creates a typed reference to an existing [CustomDbEngineVersion] resource.
  CustomDbEngineVersion.reference(String urn)
    : super(
        'aws:rds/customDbEngineVersion:CustomDbEngineVersion',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    createTime = registerOutput<String>('createTime');
    databaseInstallationFilesS3BucketName = registerOutput<String?>(
      'databaseInstallationFilesS3BucketName',
    );
    databaseInstallationFilesS3Prefix = registerOutput<String?>(
      'databaseInstallationFilesS3Prefix',
    );
    dbParameterGroupFamily = registerOutput<String>('dbParameterGroupFamily');
    description = registerOutput<String?>('description');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    filename = registerOutput<String?>('filename');
    imageId = registerOutput<String>('imageId');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    majorEngineVersion = registerOutput<String>('majorEngineVersion');
    manifest = registerOutput<String?>('manifest');
    manifestComputed = registerOutput<String>('manifestComputed');
    manifestHash = registerOutput<String?>('manifestHash');
    region = registerOutput<String>('region');
    sourceImageId = registerOutput<String?>('sourceImageId');
    status = registerOutput<String>('status');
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
