import 'package:pulumi/pulumi.dart' as pulumi;
import 'integration_args.dart';
import 'integration_provider_configuration.dart';
import 'integration_state.dart';

/// Manages an AWS Continuum integration. An integration connects Continuum to a code source: an Amazon S3 bucket, a GitLab project or group, or a GitHub account or organization.
///
/// &gt; **NOTE:** The S3 integration role must use the path `/continuum/integrations/`, trust the `continuum.amazonaws.com` service principal with an `sts:ExternalId` condition, and allow `s3:ListBucket` on the bucket. IAM changes are eventually consistent, so the provider retries creation while Continuum cannot yet assume or use a new role.
///
/// &gt; **NOTE:** Continuum does not return external IDs, access tokens or GitHub authorization values. They are kept from configuration and are not populated by import. The first apply after import records them in state without replacing the integration.
///
/// ## Example Usage
///
/// ### Amazon S3
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.continuum.Integration("example", {
///     providerConfiguration: {
///         s3: {
///             bucket: exampleAwsS3Bucket.id,
///             roleArn: continuumIntegration.arn,
///             externalId: "example-external-id",
///         },
///     },
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.continuum.Integration("example",
///     provider_configuration={
///         "s3": {
///             "bucket": example_aws_s3_bucket["id"],
///             "role_arn": continuum_integration["arn"],
///             "external_id": "example-external-id",
///         },
///     },
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Continuum.Integration("example", new()
///     {
///         ProviderConfiguration = new Aws.Continuum.Inputs.IntegrationProviderConfigurationArgs
///         {
///             S3 = new Aws.Continuum.Inputs.IntegrationProviderConfigurationS3Args
///             {
///                 Bucket = exampleAwsS3Bucket.Id,
///                 RoleArn = continuumIntegration.Arn,
///                 ExternalId = "example-external-id",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/continuum"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := continuum.NewIntegration(ctx, "example", &continuum.IntegrationArgs{
/// 			ProviderConfiguration: &continuum.IntegrationProviderConfigurationArgs{
/// 				S3: &continuum.IntegrationProviderConfigurationS3Args{
/// 					Bucket:     pulumi.Any(exampleAwsS3Bucket.Id),
/// 					RoleArn:    pulumi.Any(continuumIntegration.Arn),
/// 					ExternalId: pulumi.String("example-external-id"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// resource "aws_continuum_integration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   provider_configuration {
///     s3 {
///       bucket      = exampleAwsS3Bucket.id
///       role_arn    = continuumIntegration.arn
///       external_id = "example-external-id"
///     }
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.continuum.Integration;
/// import com.pulumi.aws.continuum.IntegrationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationS3Args;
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
///         var example = new Integration("example", IntegrationArgs.builder()
///             .providerConfiguration(IntegrationProviderConfigurationArgs.builder()
///                 .s3(IntegrationProviderConfigurationS3Args.builder()
///                     .bucket(exampleAwsS3Bucket.get("id"))
///                     .roleArn(continuumIntegration.get("arn"))
///                     .externalId("example-external-id")
///                     .build())
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:continuum:Integration
///     properties:
///       providerConfiguration:
///         s3:
///           bucket: ${exampleAwsS3Bucket.id}
///           roleArn: ${continuumIntegration.arn}
///           externalId: example-external-id
///       name: example
/// ```
///
///
/// ### GitHub
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.continuum.Integration("example", {
///     providerConfiguration: {
///         github: {
///             authorization: {
///                 authorizationCode: githubAuthorizationCode,
///                 state: githubAuthorizationState,
///             },
///             organizationName: "example-org",
///         },
///     },
///     name: "example-github",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.continuum.Integration("example",
///     provider_configuration={
///         "github": {
///             "authorization": {
///                 "authorization_code": github_authorization_code,
///                 "state": github_authorization_state,
///             },
///             "organization_name": "example-org",
///         },
///     },
///     name="example-github")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Continuum.Integration("example", new()
///     {
///         ProviderConfiguration = new Aws.Continuum.Inputs.IntegrationProviderConfigurationArgs
///         {
///             Github = new Aws.Continuum.Inputs.IntegrationProviderConfigurationGithubArgs
///             {
///                 Authorization = new Aws.Continuum.Inputs.IntegrationProviderConfigurationGithubAuthorizationArgs
///                 {
///                     AuthorizationCode = githubAuthorizationCode,
///                     State = githubAuthorizationState,
///                 },
///                 OrganizationName = "example-org",
///             },
///         },
///         Name = "example-github",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/continuum"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := continuum.NewIntegration(ctx, "example", &continuum.IntegrationArgs{
/// 			ProviderConfiguration: &continuum.IntegrationProviderConfigurationArgs{
/// 				Github: &continuum.IntegrationProviderConfigurationGithubArgs{
/// 					Authorization: &continuum.IntegrationProviderConfigurationGithubAuthorizationArgs{
/// 						AuthorizationCode: pulumi.Any(githubAuthorizationCode),
/// 						State:             pulumi.Any(githubAuthorizationState),
/// 					},
/// 					OrganizationName: pulumi.String("example-org"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example-github"),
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
/// resource "aws_continuum_integration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   provider_configuration {
///     github {
///       authorization {
///         authorization_code = githubAuthorizationCode
///         state              = githubAuthorizationState
///       }
///       organization_name = "example-org"
///     }
///   }
///   name = "example-github"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.continuum.Integration;
/// import com.pulumi.aws.continuum.IntegrationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationGithubArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationGithubAuthorizationArgs;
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
///         var example = new Integration("example", IntegrationArgs.builder()
///             .providerConfiguration(IntegrationProviderConfigurationArgs.builder()
///                 .github(IntegrationProviderConfigurationGithubArgs.builder()
///                     .authorization(IntegrationProviderConfigurationGithubAuthorizationArgs.builder()
///                         .authorizationCode(githubAuthorizationCode)
///                         .state(githubAuthorizationState)
///                         .build())
///                     .organizationName("example-org")
///                     .build())
///                 .build())
///             .name("example-github")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:continuum:Integration
///     properties:
///       providerConfiguration:
///         github:
///           authorization:
///             authorizationCode: ${githubAuthorizationCode}
///             state: ${githubAuthorizationState}
///           organizationName: example-org
///       name: example-github
/// ```
///
///
/// ### GitLab
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.continuum.Integration("example", {
///     providerConfiguration: {
///         gitlab: {
///             accessToken: gitlabAccessToken,
///             instanceUrl: "https://gitlab.example.com",
///             targetPath: "example-group/example-project",
///             targetType: "PROJECT",
///         },
///     },
///     name: "example-gitlab",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.continuum.Integration("example",
///     provider_configuration={
///         "gitlab": {
///             "access_token": gitlab_access_token,
///             "instance_url": "https://gitlab.example.com",
///             "target_path": "example-group/example-project",
///             "target_type": "PROJECT",
///         },
///     },
///     name="example-gitlab")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Continuum.Integration("example", new()
///     {
///         ProviderConfiguration = new Aws.Continuum.Inputs.IntegrationProviderConfigurationArgs
///         {
///             Gitlab = new Aws.Continuum.Inputs.IntegrationProviderConfigurationGitlabArgs
///             {
///                 AccessToken = gitlabAccessToken,
///                 InstanceUrl = "https://gitlab.example.com",
///                 TargetPath = "example-group/example-project",
///                 TargetType = "PROJECT",
///             },
///         },
///         Name = "example-gitlab",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/continuum"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := continuum.NewIntegration(ctx, "example", &continuum.IntegrationArgs{
/// 			ProviderConfiguration: &continuum.IntegrationProviderConfigurationArgs{
/// 				Gitlab: &continuum.IntegrationProviderConfigurationGitlabArgs{
/// 					AccessToken: pulumi.Any(gitlabAccessToken),
/// 					InstanceUrl: pulumi.String("https://gitlab.example.com"),
/// 					TargetPath:  pulumi.String("example-group/example-project"),
/// 					TargetType:  pulumi.String("PROJECT"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example-gitlab"),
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
/// resource "aws_continuum_integration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   provider_configuration {
///     gitlab {
///       access_token = gitlabAccessToken
///       instance_url = "https://gitlab.example.com"
///       target_path  = "example-group/example-project"
///       target_type  = "PROJECT"
///     }
///   }
///   name = "example-gitlab"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.continuum.Integration;
/// import com.pulumi.aws.continuum.IntegrationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationArgs;
/// import com.pulumi.aws.continuum.inputs.IntegrationProviderConfigurationGitlabArgs;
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
///         var example = new Integration("example", IntegrationArgs.builder()
///             .providerConfiguration(IntegrationProviderConfigurationArgs.builder()
///                 .gitlab(IntegrationProviderConfigurationGitlabArgs.builder()
///                     .accessToken(gitlabAccessToken)
///                     .instanceUrl("https://gitlab.example.com")
///                     .targetPath("example-group/example-project")
///                     .targetType("PROJECT")
///                     .build())
///                 .build())
///             .name("example-gitlab")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:continuum:Integration
///     properties:
///       providerConfiguration:
///         gitlab:
///           accessToken: ${gitlabAccessToken}
///           instanceUrl: https://gitlab.example.com
///           targetPath: example-group/example-project
///           targetType: PROJECT
///       name: example-gitlab
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `id` (String) ID of the integration.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import `aws.continuum.Integration` using the ID. For example:
///
/// ```sh
/// $ pulumi import aws:continuum/integration:Integration example 01a17e22728b7d25b3a2294e0ca5c35e
/// ```
class Integration extends pulumi.CustomResource {
  /// ARN of the integration.
  late final pulumi.Output<String> arn;
  /// Time the integration was created.
  late final pulumi.Output<String> createdAt;
  /// Type of the integration: `GITHUB`, `GITLAB` or `S3`.
  late final pulumi.Output<String> integrationType;
  /// Name of the integration. Must be between 1 and 255 characters.
  late final pulumi.Output<String> name;
  /// Code source configuration. See `providerConfiguration` below.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<IntegrationProviderConfiguration> providerConfiguration;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Time the integration was last updated.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Integration].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Integration]. {@macro pulumi_continuum_integration_integration_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Integration(
    String name, {
    IntegrationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:continuum/integration:Integration',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    integrationType = registerOutput<String>('integrationType');
    this.name = registerOutput<String>('name');
    providerConfiguration = registerOutput<IntegrationProviderConfiguration>('providerConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return IntegrationProviderConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Integration] resource's state with the given [name] and [id].
  static Integration get(
    String name,
    pulumi.Input<String> id, {
    IntegrationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Integration._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Integration._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:continuum/integration:Integration',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    integrationType = registerOutput<String>('integrationType');
    this.name = registerOutput<String>('name');
    providerConfiguration = registerOutput<IntegrationProviderConfiguration>('providerConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return IntegrationProviderConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Integration] resource.
  Integration.reference(String urn)
    : super(
        'aws:continuum/integration:Integration',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    integrationType = registerOutput<String>('integrationType');
    this.name = registerOutput<String>('name');
    providerConfiguration = registerOutput<IntegrationProviderConfiguration>('providerConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return IntegrationProviderConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
