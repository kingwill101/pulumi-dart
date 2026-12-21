import 'package:pulumi/pulumi.dart' as pulumi;
import 'model_args.dart';
import 'model_container.dart';
import 'model_inference_execution_config.dart';
import 'model_primary_container.dart';
import 'model_state.dart';
import 'model_vpc_config.dart';

/// Manages an Amazon SageMaker AI Model.
///
/// ## Example Usage
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const assumeRole = aws.iam.getPolicyDocument({
///     statements: [{
///         principals: [{
///             type: "Service",
///             identifiers: ["sagemaker.amazonaws.com"],
///         }],
///         actions: ["sts:AssumeRole"],
///     }],
/// });
/// const exampleRole = new aws.iam.Role("example", {assumeRolePolicy: assumeRole.then(assumeRole => assumeRole.json)});
/// const test = aws.sagemaker.getPrebuiltEcrImage({
///     repositoryName: "kmeans",
/// });
/// const example = new aws.sagemaker.Model("example", {
///     primaryContainer: {
///         image: test.then(test => test.registryPath),
///     },
///     name: "my-model",
///     executionRoleArn: exampleRole.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// assume_role = aws.iam.get_policy_document(statements=[{
///     "principals": [{
///         "type": "Service",
///         "identifiers": ["sagemaker.amazonaws.com"],
///     }],
///     "actions": ["sts:AssumeRole"],
/// }])
/// example_role = aws.iam.Role("example", assume_role_policy=assume_role.json)
/// test = aws.sagemaker.get_prebuilt_ecr_image(repository_name="kmeans")
/// example = aws.sagemaker.Model("example",
///     primary_container={
///         "image": test.registry_path,
///     },
///     name="my-model",
///     execution_role_arn=example_role.arn)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var assumeRole = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Principals = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementPrincipalInputArgs
///                     {
///                         Type = "Service",
///                         Identifiers = new[]
///                         {
///                             "sagemaker.amazonaws.com",
///                         },
///                     },
///                 },
///                 Actions = new[]
///                 {
///                     "sts:AssumeRole",
///                 },
///             },
///         },
///     });
///
///     var exampleRole = new Aws.Iam.Role("example", new()
///     {
///         AssumeRolePolicy = assumeRole.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var test = Aws.Sagemaker.GetPrebuiltEcrImage.Invoke(new()
///     {
///         RepositoryName = "kmeans",
///     });
///
///     var example = new Aws.Sagemaker.Model("example", new()
///     {
///         PrimaryContainer = new Aws.Sagemaker.Inputs.ModelPrimaryContainerArgs
///         {
///             Image = test.Apply(getPrebuiltEcrImageResult => getPrebuiltEcrImageResult.RegistryPath),
///         },
///         Name = "my-model",
///         ExecutionRoleArn = exampleRole.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sagemaker"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		assumeRole, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Principals: []iam.GetPolicyDocumentStatementPrincipal{
/// 						{
/// 							Type: "Service",
/// 							Identifiers: []string{
/// 								"sagemaker.amazonaws.com",
/// 							},
/// 						},
/// 					},
/// 					Actions: []string{
/// 						"sts:AssumeRole",
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleRole, err := iam.NewRole(ctx, "example", &iam.RoleArgs{
/// 			AssumeRolePolicy: pulumi.String(assumeRole.Json),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		test, err := sagemaker.GetPrebuiltEcrImage(ctx, &sagemaker.GetPrebuiltEcrImageArgs{
/// 			RepositoryName: "kmeans",
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = sagemaker.NewModel(ctx, "example", &sagemaker.ModelArgs{
/// 			PrimaryContainer: &sagemaker.ModelPrimaryContainerArgs{
/// 				Image: pulumi.String(test.RegistryPath),
/// 			},
/// 			Name:             pulumi.String("my-model"),
/// 			ExecutionRoleArn: exampleRole.Arn,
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
/// data "aws_iam_policy_document" "assumeRole" {
///   statement {
///     principals {
///       type        = "Service"
///       identifiers = ["sagemaker.amazonaws.com"]
///     }
///     actions = ["sts:AssumeRole"]
///   }
/// }
/// data "aws_sagemaker_prebuilt_ecr_image" "test" {
///   repository_name = "kmeans"
/// }
///
/// resource "aws_sagemaker_model" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   primary_container {
///     image = data.aws_sagemaker_prebuilt_ecr_image.test.registry_path
///   }
///   name               = "my-model"
///   execution_role_arn = aws_iam_role.example.arn
/// }
/// resource "aws_iam_role" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   assume_role_policy = data.aws_iam_policy_document.assumeRole.json
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iam.IamFunctions;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementPrincipalArgs;
/// import com.pulumi.aws.iam.Role;
/// import com.pulumi.aws.iam.RoleArgs;
/// import com.pulumi.aws.sagemaker.SagemakerFunctions;
/// import com.pulumi.aws.sagemaker.inputs.GetPrebuiltEcrImageArgs;
/// import com.pulumi.aws.sagemaker.Model;
/// import com.pulumi.aws.sagemaker.ModelArgs;
/// import com.pulumi.aws.sagemaker.inputs.ModelPrimaryContainerArgs;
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
///         final var assumeRole = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .principals(GetPolicyDocumentStatementPrincipalArgs.builder()
///                     .type("Service")
///                     .identifiers("sagemaker.amazonaws.com")
///                     .build())
///                 .actions("sts:AssumeRole")
///                 .build())
///             .build());
///
///         var exampleRole = new Role("exampleRole", RoleArgs.builder()
///             .assumeRolePolicy(assumeRole.json())
///             .build());
///
///         final var test = SagemakerFunctions.getPrebuiltEcrImage(GetPrebuiltEcrImageArgs.builder()
///             .repositoryName("kmeans")
///             .build());
///
///         var example = new Model("example", ModelArgs.builder()
///             .primaryContainer(ModelPrimaryContainerArgs.builder()
///                 .image(test.registryPath())
///                 .build())
///             .name("my-model")
///             .executionRoleArn(exampleRole.arn())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:sagemaker:Model
///     properties:
///       primaryContainer:
///         image: ${test.registryPath}
///       name: my-model
///       executionRoleArn: ${exampleRole.arn}
///   exampleRole:
///     type: aws:iam:Role
///     name: example
///     properties:
///       assumeRolePolicy: ${assumeRole.json}
/// variables:
///   assumeRole:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - principals:
///               - type: Service
///                 identifiers:
///                   - sagemaker.amazonaws.com
///             actions:
///               - sts:AssumeRole
///   test:
///     fn::invoke:
///       function: aws:sagemaker:getPrebuiltEcrImage
///       arguments:
///         repositoryName: kmeans
/// ```
///
///
/// ### Model Artifacts in Amazon S3
///
/// This example uses a custom inference image from Amazon ECR and model artifacts uploaded to Amazon S3. The inference image must be pushed to the repository before the model is created, and the execution role must be able to pull the image and read the model artifacts.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const exampleBucket = new aws.s3.Bucket("example", {bucket: "example"});
/// const exampleBucketObjectv2 = new aws.s3.BucketObjectv2("example", {
///     bucket: exampleBucket.bucket,
///     key: "model.tar.gz",
///     source: new pulumi.asset.FileAsset("model.tar.gz"),
/// });
/// const exampleRepository = new aws.ecr.Repository("example", {name: "example"});
/// const assumeRole = aws.iam.getPolicyDocument({
///     statements: [{
///         principals: [{
///             type: "Service",
///             identifiers: ["sagemaker.amazonaws.com"],
///         }],
///         actions: ["sts:AssumeRole"],
///     }],
/// });
/// const exampleRole = new aws.iam.Role("example", {
///     name: "example-sagemaker-model",
///     assumeRolePolicy: assumeRole.then(assumeRole => assumeRole.json),
/// });
/// const example = aws.iam.getPolicyDocumentOutput({
///     statements: [
///         {
///             actions: ["s3:GetObject"],
///             resources: [pulumi.interpolate`${exampleBucket.arn}/*`],
///         },
///         {
///             actions: ["ecr:GetAuthorizationToken"],
///             resources: ["*"],
///         },
///         {
///             actions: [
///                 "ecr:BatchCheckLayerAvailability",
///                 "ecr:BatchGetImage",
///                 "ecr:GetDownloadUrlForLayer",
///             ],
///             resources: [exampleRepository.arn],
///         },
///     ],
/// });
/// const exampleRolePolicy = new aws.iam.RolePolicy("example", {
///     name: "example-sagemaker-model",
///     role: exampleRole.id,
///     policy: example.json,
/// });
/// const exampleModel = new aws.sagemaker.Model("example", {
///     primaryContainer: {
///         image: pulumi.interpolate`${exampleRepository.repositoryUrl}:latest`,
///         modelDataUrl: pulumi.interpolate`s3://${exampleBucketObjectv2.bucket}/${exampleBucketObjectv2.key}`,
///     },
///     name: "example",
///     executionRoleArn: exampleRole.arn,
/// }, {
///     dependsOn: [exampleRolePolicy],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example_bucket = aws.s3.Bucket("example", bucket="example")
/// example_bucket_objectv2 = aws.s3.BucketObjectv2("example",
///     bucket=example_bucket.bucket,
///     key="model.tar.gz",
///     source=pulumi.FileAsset("model.tar.gz"))
/// example_repository = aws.ecr.Repository("example", name="example")
/// assume_role = aws.iam.get_policy_document(statements=[{
///     "principals": [{
///         "type": "Service",
///         "identifiers": ["sagemaker.amazonaws.com"],
///     }],
///     "actions": ["sts:AssumeRole"],
/// }])
/// example_role = aws.iam.Role("example",
///     name="example-sagemaker-model",
///     assume_role_policy=assume_role.json)
/// example = aws.iam.get_policy_document_output(statements=[
///     {
///         "actions": ["s3:GetObject"],
///         "resources": [example_bucket.arn.apply(lambda arn: f"{arn}/*")],
///     },
///     {
///         "actions": ["ecr:GetAuthorizationToken"],
///         "resources": ["*"],
///     },
///     {
///         "actions": [
///             "ecr:BatchCheckLayerAvailability",
///             "ecr:BatchGetImage",
///             "ecr:GetDownloadUrlForLayer",
///         ],
///         "resources": [example_repository.arn],
///     },
/// ])
/// example_role_policy = aws.iam.RolePolicy("example",
///     name="example-sagemaker-model",
///     role=example_role.id,
///     policy=example.json)
/// example_model = aws.sagemaker.Model("example",
///     primary_container={
///         "image": example_repository.repository_url.apply(lambda repository_url: f"{repository_url}:latest"),
///         "model_data_url": pulumi.Output.all(
///             bucket=example_bucket_objectv2.bucket,
///             key=example_bucket_objectv2.key
/// ).apply(lambda resolved_outputs: f"s3://{resolved_outputs['bucket']}/{resolved_outputs['key']}")
/// ,
///     },
///     name="example",
///     execution_role_arn=example_role.arn,
///     opts = pulumi.ResourceOptions(depends_on=[example_role_policy]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleBucket = new Aws.S3.Bucket("example", new()
///     {
///         BucketName = "example",
///     });
///
///     var exampleBucketObjectv2 = new Aws.S3.BucketObjectv2("example", new()
///     {
///         Bucket = exampleBucket.BucketName,
///         Key = "model.tar.gz",
///         Source = new FileAsset("model.tar.gz"),
///     });
///
///     var exampleRepository = new Aws.Ecr.Repository("example", new()
///     {
///         Name = "example",
///     });
///
///     var assumeRole = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Principals = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementPrincipalInputArgs
///                     {
///                         Type = "Service",
///                         Identifiers = new[]
///                         {
///                             "sagemaker.amazonaws.com",
///                         },
///                     },
///                 },
///                 Actions = new[]
///                 {
///                     "sts:AssumeRole",
///                 },
///             },
///         },
///     });
///
///     var exampleRole = new Aws.Iam.Role("example", new()
///     {
///         Name = "example-sagemaker-model",
///         AssumeRolePolicy = assumeRole.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var example = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Actions = new[]
///                 {
///                     "s3:GetObject",
///                 },
///                 Resources = new[]
///                 {
///                     $"{exampleBucket.Arn}/*",
///                 },
///             },
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Actions = new[]
///                 {
///                     "ecr:GetAuthorizationToken",
///                 },
///                 Resources = new[]
///                 {
///                     "*",
///                 },
///             },
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Actions = new[]
///                 {
///                     "ecr:BatchCheckLayerAvailability",
///                     "ecr:BatchGetImage",
///                     "ecr:GetDownloadUrlForLayer",
///                 },
///                 Resources = new[]
///                 {
///                     exampleRepository.Arn,
///                 },
///             },
///         },
///     });
///
///     var exampleRolePolicy = new Aws.Iam.RolePolicy("example", new()
///     {
///         Name = "example-sagemaker-model",
///         Role = exampleRole.Id,
///         Policy = example.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var exampleModel = new Aws.Sagemaker.Model("example", new()
///     {
///         PrimaryContainer = new Aws.Sagemaker.Inputs.ModelPrimaryContainerArgs
///         {
///             Image = exampleRepository.RepositoryUrl.Apply(repositoryUrl => $"{repositoryUrl}:latest"),
///             ModelDataUrl = Output.Tuple(exampleBucketObjectv2.Bucket, exampleBucketObjectv2.Key).Apply(values =>
///             {
///                 var bucket = values.Item1;
///                 var key = values.Item2;
///                 return $"s3://{bucket}/{key}";
///             }),
///         },
///         Name = "example",
///         ExecutionRoleArn = exampleRole.Arn,
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             exampleRolePolicy,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"fmt"
///
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ecr"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sagemaker"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		exampleBucket, err := s3.NewBucket(ctx, "example", &s3.BucketArgs{
/// 			Bucket: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleBucketObjectv2, err := s3.NewBucketObjectv2(ctx, "example", &s3.BucketObjectv2Args{
/// 			Bucket: exampleBucket.Bucket,
/// 			Key:    pulumi.String("model.tar.gz"),
/// 			Source: pulumi.NewFileAsset("model.tar.gz"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleRepository, err := ecr.NewRepository(ctx, "example", &ecr.RepositoryArgs{
/// 			Name: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		assumeRole, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Principals: []iam.GetPolicyDocumentStatementPrincipal{
/// 						{
/// 							Type: "Service",
/// 							Identifiers: []string{
/// 								"sagemaker.amazonaws.com",
/// 							},
/// 						},
/// 					},
/// 					Actions: []string{
/// 						"sts:AssumeRole",
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleRole, err := iam.NewRole(ctx, "example", &iam.RoleArgs{
/// 			Name:             pulumi.String("example-sagemaker-model"),
/// 			AssumeRolePolicy: pulumi.String(assumeRole.Json),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example := iam.GetPolicyDocumentOutput(ctx, iam.GetPolicyDocumentOutputArgs{
/// 			Statements: iam.GetPolicyDocumentStatementArray{
/// 				&iam.GetPolicyDocumentStatementArgs{
/// 					Actions: pulumi.StringArray{
/// 						pulumi.String("s3:GetObject"),
/// 					},
/// 					Resources: pulumi.StringArray{
/// 						exampleBucket.Arn.ApplyT(func(arn string) (string, error) {
/// 							return fmt.Sprintf("%v/*", arn), nil
/// 						}).(pulumi.StringOutput),
/// 					},
/// 				},
/// 				&iam.GetPolicyDocumentStatementArgs{
/// 					Actions: pulumi.StringArray{
/// 						pulumi.String("ecr:GetAuthorizationToken"),
/// 					},
/// 					Resources: pulumi.StringArray{
/// 						pulumi.String("*"),
/// 					},
/// 				},
/// 				&iam.GetPolicyDocumentStatementArgs{
/// 					Actions: pulumi.StringArray{
/// 						pulumi.String("ecr:BatchCheckLayerAvailability"),
/// 						pulumi.String("ecr:BatchGetImage"),
/// 						pulumi.String("ecr:GetDownloadUrlForLayer"),
/// 					},
/// 					Resources: pulumi.StringArray{
/// 						exampleRepository.Arn,
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		exampleRolePolicy, err := iam.NewRolePolicy(ctx, "example", &iam.RolePolicyArgs{
/// 			Name:   pulumi.String("example-sagemaker-model"),
/// 			Role:   exampleRole.ID(),
/// 			Policy: example.Json(),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = sagemaker.NewModel(ctx, "example", &sagemaker.ModelArgs{
/// 			PrimaryContainer: &sagemaker.ModelPrimaryContainerArgs{
/// 				Image: exampleRepository.RepositoryUrl.ApplyT(func(repositoryUrl string) (string, error) {
/// 					return fmt.Sprintf("%v:latest", repositoryUrl), nil
/// 				}).(pulumi.StringOutput),
/// 				ModelDataUrl: pulumi.All(exampleBucketObjectv2.Bucket, exampleBucketObjectv2.Key).ApplyT(func(_args []interface{}) (string, error) {
/// 					bucket := _args[0].(string)
/// 					key := _args[1].(string)
/// 					return fmt.Sprintf("s3://%v/%v", bucket, key), nil
/// 				}).(pulumi.StringOutput),
/// 			},
/// 			Name:             pulumi.String("example"),
/// 			ExecutionRoleArn: exampleRole.Arn,
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			exampleRolePolicy,
/// 		}))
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
/// data "aws_iam_policy_document" "assumeRole" {
///   statement {
///     principals {
///       type        = "Service"
///       identifiers = ["sagemaker.amazonaws.com"]
///     }
///     actions = ["sts:AssumeRole"]
///   }
/// }
/// data "aws_iam_policy_document" "example" {
///   statement {
///     actions   = ["s3:GetObject"]
///     resources = ["${aws_s3_bucket.example.arn}/*"]
///   }
///   statement {
///     actions   = ["ecr:GetAuthorizationToken"]
///     resources = ["*"]
///   }
///   statement {
///     actions   = ["ecr:BatchCheckLayerAvailability", "ecr:BatchGetImage", "ecr:GetDownloadUrlForLayer"]
///     resources = [aws_ecr_repository.example.arn]
///   }
/// }
///
/// resource "aws_s3_bucket" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bucket = "example"
/// }
/// resource "aws_s3_bucket_objectv2" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bucket = aws_s3_bucket.example.bucket
///   key    = "model.tar.gz"
///   source = fileasset("model.tar.gz")
/// }
/// resource "aws_ecr_repository" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "example"
/// }
/// resource "aws_iam_role" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name               = "example-sagemaker-model"
///   assume_role_policy = data.aws_iam_policy_document.assumeRole.json
/// }
/// resource "aws_iam_role_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "example-sagemaker-model"
///   role   = aws_iam_role.example.id
///   policy = data.aws_iam_policy_document.example.json
/// }
/// resource "aws_sagemaker_model" "example" {
///   depends_on = [aws_iam_role_policy.example]
///   lifecycle {
///     create_before_destroy = true
///   }
///   primary_container {
///     image          ="${aws_ecr_repository.example.repository_url}:latest"
///     model_data_url ="s3://${aws_s3_bucket_objectv2.example.bucket}/${aws_s3_bucket_objectv2.example.key}"
///   }
///   name               = "example"
///   execution_role_arn = aws_iam_role.example.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.s3.Bucket;
/// import com.pulumi.aws.s3.BucketArgs;
/// import com.pulumi.aws.s3.BucketObjectv2;
/// import com.pulumi.aws.s3.BucketObjectv2Args;
/// import com.pulumi.aws.ecr.Repository;
/// import com.pulumi.aws.ecr.RepositoryArgs;
/// import com.pulumi.aws.iam.IamFunctions;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementPrincipalArgs;
/// import com.pulumi.aws.iam.Role;
/// import com.pulumi.aws.iam.RoleArgs;
/// import com.pulumi.aws.iam.RolePolicy;
/// import com.pulumi.aws.iam.RolePolicyArgs;
/// import com.pulumi.aws.sagemaker.Model;
/// import com.pulumi.aws.sagemaker.ModelArgs;
/// import com.pulumi.aws.sagemaker.inputs.ModelPrimaryContainerArgs;
/// import com.pulumi.asset.FileAsset;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         var exampleBucket = new Bucket("exampleBucket", BucketArgs.builder()
///             .bucket("example")
///             .build());
///
///         var exampleBucketObjectv2 = new BucketObjectv2("exampleBucketObjectv2", BucketObjectv2Args.builder()
///             .bucket(exampleBucket.bucket())
///             .key("model.tar.gz")
///             .source(new FileAsset("model.tar.gz"))
///             .build());
///
///         var exampleRepository = new Repository("exampleRepository", RepositoryArgs.builder()
///             .name("example")
///             .build());
///
///         final var assumeRole = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .principals(GetPolicyDocumentStatementPrincipalArgs.builder()
///                     .type("Service")
///                     .identifiers("sagemaker.amazonaws.com")
///                     .build())
///                 .actions("sts:AssumeRole")
///                 .build())
///             .build());
///
///         var exampleRole = new Role("exampleRole", RoleArgs.builder()
///             .name("example-sagemaker-model")
///             .assumeRolePolicy(assumeRole.json())
///             .build());
///
///         final var example = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(
///                 GetPolicyDocumentStatementArgs.builder()
///                     .actions("s3:GetObject")
///                     .resources(exampleBucket.arn().applyValue(_arn -> String.format("%s/*", _arn)))
///                     .build(),
///                 GetPolicyDocumentStatementArgs.builder()
///                     .actions("ecr:GetAuthorizationToken")
///                     .resources("*")
///                     .build(),
///                 GetPolicyDocumentStatementArgs.builder()
///                     .actions(
///                         "ecr:BatchCheckLayerAvailability",
///                         "ecr:BatchGetImage",
///                         "ecr:GetDownloadUrlForLayer")
///                     .resources(exampleRepository.arn())
///                     .build())
///             .build());
///
///         var exampleRolePolicy = new RolePolicy("exampleRolePolicy", RolePolicyArgs.builder()
///             .name("example-sagemaker-model")
///             .role(exampleRole.id())
///             .policy(example.applyValue(_example -> _example.json()))
///             .build());
///
///         var exampleModel = new Model("exampleModel", ModelArgs.builder()
///             .primaryContainer(ModelPrimaryContainerArgs.builder()
///                 .image(exampleRepository.repositoryUrl().applyValue(_repositoryUrl -> String.format("%s:latest", _repositoryUrl)))
///                 .modelDataUrl(Output.tuple(exampleBucketObjectv2.bucket(), exampleBucketObjectv2.key()).applyValue(values -> {
///                     var bucket = values.t1;
///                     var key = values.t2;
///                     return String.format("s3://%s/%s", bucket,key);
///                 }))
///                 .build())
///             .name("example")
///             .executionRoleArn(exampleRole.arn())
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(exampleRolePolicy)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleBucket:
///     type: aws:s3:Bucket
///     name: example
///     properties:
///       bucket: example
///   exampleBucketObjectv2:
///     type: aws:s3:BucketObjectv2
///     name: example
///     properties:
///       bucket: ${exampleBucket.bucket}
///       key: model.tar.gz
///       source:
///         fn::fileAsset: model.tar.gz
///   exampleRepository:
///     type: aws:ecr:Repository
///     name: example
///     properties:
///       name: example
///   exampleRole:
///     type: aws:iam:Role
///     name: example
///     properties:
///       name: example-sagemaker-model
///       assumeRolePolicy: ${assumeRole.json}
///   exampleRolePolicy:
///     type: aws:iam:RolePolicy
///     name: example
///     properties:
///       name: example-sagemaker-model
///       role: ${exampleRole.id}
///       policy: ${example.json}
///   exampleModel:
///     type: aws:sagemaker:Model
///     name: example
///     properties:
///       primaryContainer:
///         image: ${exampleRepository.repositoryUrl}:latest
///         modelDataUrl: s3://${exampleBucketObjectv2.bucket}/${exampleBucketObjectv2.key}
///       name: example
///       executionRoleArn: ${exampleRole.arn}
///     options:
///       dependsOn:
///         - ${exampleRolePolicy}
/// variables:
///   assumeRole:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - principals:
///               - type: Service
///                 identifiers:
///                   - sagemaker.amazonaws.com
///             actions:
///               - sts:AssumeRole
///   example:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - actions:
///               - s3:GetObject
///             resources:
///               - ${exampleBucket.arn}/*
///           - actions:
///               - ecr:GetAuthorizationToken
///             resources:
///               - '*'
///           - actions:
///               - ecr:BatchCheckLayerAvailability
///               - ecr:BatchGetImage
///               - ecr:GetDownloadUrlForLayer
///             resources:
///               - ${exampleRepository.arn}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import models using the `name`. For example:
///
/// ```sh
/// $ pulumi import aws:sagemaker/model:Model example model-foo
/// ```
class Model extends pulumi.CustomResource {
  /// ARN assigned by AWS to this model.
  late final pulumi.Output<String> arn;
  /// Specifies containers in the inference pipeline. If not specified, the `primaryContainer` argument is required. Fields are documented below.
  late final pulumi.Output<List<ModelContainer>?> containers;
  /// Isolates the model container. No inbound or outbound network calls can be made to or from the model container.
  late final pulumi.Output<bool?> enableNetworkIsolation;
  /// A role that SageMaker AI can assume to access model artifacts and docker images for deployment.
  late final pulumi.Output<String> executionRoleArn;
  /// Specifies details of how containers in a multi-container endpoint are called. See Inference Execution Config.
  late final pulumi.Output<ModelInferenceExecutionConfig> inferenceExecutionConfig;
  /// Name of the model (must be unique). If omitted, the provider will assign a random, unique name.
  late final pulumi.Output<String> name;
  /// Primary docker image containing inference code that is used when the model is deployed for predictions.  If not specified, the `container` argument is required. Fields are documented below.
  late final pulumi.Output<ModelPrimaryContainer?> primaryContainer;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// Specifies the VPC that you want your model to connect to. This configuration is used in hosting services and in batch transform. See VPC Config.
  late final pulumi.Output<ModelVpcConfig?> vpcConfig;

  /// Creates a new [Model].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Model]. {@macro pulumi_sagemaker_model_model_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Model(
    String name, {
    ModelArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:sagemaker/model:Model',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    containers = registerOutput<List<ModelContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<ModelContainer>(guardedValue, (value) => ModelContainer.fromMap((value as Map).cast<String, dynamic>())); });
    enableNetworkIsolation = registerOutput<bool?>('enableNetworkIsolation');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    inferenceExecutionConfig = registerOutput<ModelInferenceExecutionConfig>('inferenceExecutionConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelInferenceExecutionConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    primaryContainer = registerOutput<ModelPrimaryContainer?>('primaryContainer', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelPrimaryContainer.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcConfig = registerOutput<ModelVpcConfig?>('vpcConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelVpcConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Gets an existing [Model] resource's state with the given [name] and [id].
  static Model get(
    String name,
    pulumi.Input<String> id, {
    ModelState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Model._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Model._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:sagemaker/model:Model',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    containers = registerOutput<List<ModelContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<ModelContainer>(guardedValue, (value) => ModelContainer.fromMap((value as Map).cast<String, dynamic>())); });
    enableNetworkIsolation = registerOutput<bool?>('enableNetworkIsolation');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    inferenceExecutionConfig = registerOutput<ModelInferenceExecutionConfig>('inferenceExecutionConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelInferenceExecutionConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    primaryContainer = registerOutput<ModelPrimaryContainer?>('primaryContainer', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelPrimaryContainer.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcConfig = registerOutput<ModelVpcConfig?>('vpcConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelVpcConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Creates a typed reference to an existing [Model] resource.
  Model.reference(String urn)
    : super(
        'aws:sagemaker/model:Model',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    containers = registerOutput<List<ModelContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<ModelContainer>(guardedValue, (value) => ModelContainer.fromMap((value as Map).cast<String, dynamic>())); });
    enableNetworkIsolation = registerOutput<bool?>('enableNetworkIsolation');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    inferenceExecutionConfig = registerOutput<ModelInferenceExecutionConfig>('inferenceExecutionConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelInferenceExecutionConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    primaryContainer = registerOutput<ModelPrimaryContainer?>('primaryContainer', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelPrimaryContainer.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcConfig = registerOutput<ModelVpcConfig?>('vpcConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return ModelVpcConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }
}
