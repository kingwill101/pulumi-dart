import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_formation_stack_args.dart';
import 'cloud_formation_stack_state.dart';

/// Manages an Application CloudFormation Stack from the Serverless Application Repository.
///
/// &gt; **Warning:** CloudFormation masks `NoEcho` parameter values as `****` in API responses, which may set an expectation that they remain hidden. They do not — like any other argument, the configured value is persisted to state. To mask a specific parameter in plan and `terraform show` output, wrap it with Terraform's `sensitive()` function, for example `parameters = { password = sensitive(var.password) }`.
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
/// const current = aws.getPartition({});
/// const currentGetRegion = aws.getRegion({});
/// const postgres_rotator = new aws.serverlessrepository.CloudFormationStack("postgres-rotator", {
///     name: "postgres-rotator",
///     applicationId: "arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser",
///     capabilities: [
///         "CAPABILITY_IAM",
///         "CAPABILITY_RESOURCE_POLICY",
///     ],
///     parameters: {
///         functionName: "func-postgres-rotator",
///         endpoint: Promise.all([currentGetRegion, current]).then(([currentGetRegion, current]) => `secretsmanager.${currentGetRegion.region}.${current.dnsSuffix}`),
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_partition()
/// current_get_region = aws.get_region()
/// postgres_rotator = aws.serverlessrepository.CloudFormationStack("postgres-rotator",
///     name="postgres-rotator",
///     application_id="arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser",
///     capabilities=[
///         "CAPABILITY_IAM",
///         "CAPABILITY_RESOURCE_POLICY",
///     ],
///     parameters={
///         "functionName": "func-postgres-rotator",
///         "endpoint": f"secretsmanager.{current_get_region.region}.{current.dns_suffix}",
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
///     var current = Aws.GetPartition.Invoke();
///
///     var currentGetRegion = Aws.GetRegion.Invoke();
///
///     var postgres_rotator = new Aws.ServerlessRepository.CloudFormationStack("postgres-rotator", new()
///     {
///         Name = "postgres-rotator",
///         ApplicationId = "arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser",
///         Capabilities = new[]
///         {
///             "CAPABILITY_IAM",
///             "CAPABILITY_RESOURCE_POLICY",
///         },
///         Parameters =
///         {
///             { "functionName", "func-postgres-rotator" },
///             { "endpoint", Output.Tuple(currentGetRegion, current).Apply(values =>
///             {
///                 var currentGetRegion = values.Item1;
///                 var current = values.Item2;
///                 return $"secretsmanager.{currentGetRegion.Apply(getRegionResult => getRegionResult.Region)}.{current.Apply(getPartitionResult => getPartitionResult.DnsSuffix)}";
///             }) },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/serverlessrepository"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetPartition(ctx, &aws.GetPartitionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetRegion, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = serverlessrepository.NewCloudFormationStack(ctx, "postgres-rotator", &serverlessrepository.CloudFormationStackArgs{
/// 			Name:          pulumi.String("postgres-rotator"),
/// 			ApplicationId: pulumi.String("arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser"),
/// 			Capabilities: pulumi.StringArray{
/// 				pulumi.String("CAPABILITY_IAM"),
/// 				pulumi.String("CAPABILITY_RESOURCE_POLICY"),
/// 			},
/// 			Parameters: pulumi.StringMap{
/// 				"functionName": pulumi.String("func-postgres-rotator"),
/// 				"endpoint":     pulumi.Sprintf("secretsmanager.%v.%v", currentGetRegion.Region, current.DnsSuffix),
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
/// data "aws_partition" "current" {
/// }
/// data "aws_region" "currentGetRegion" {
/// }
///
/// resource "aws_serverlessrepository_cloud_formation_stack" "postgres-rotator" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name           = "postgres-rotator"
///   application_id = "arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser"
///   capabilities   = ["CAPABILITY_IAM", "CAPABILITY_RESOURCE_POLICY"]
///   parameters = {
///     "functionName" = "func-postgres-rotator"
///     "endpoint"     ="secretsmanager.${data.aws_region.currentGetRegion.region}.${data.aws_partition.current.dns_suffix}"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetPartitionArgs;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.serverlessrepository.CloudFormationStack;
/// import com.pulumi.aws.serverlessrepository.CloudFormationStackArgs;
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
///         final var current = AwsFunctions.getPartition(GetPartitionArgs.builder()
///             .build());
///
///         final var currentGetRegion = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         var postgres_rotator = new CloudFormationStack("postgres-rotator", CloudFormationStackArgs.builder()
///             .name("postgres-rotator")
///             .applicationId("arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser")
///             .capabilities(
///                 "CAPABILITY_IAM",
///                 "CAPABILITY_RESOURCE_POLICY")
///             .parameters(Map.ofEntries(
///                 Map.entry("functionName", "func-postgres-rotator"),
///                 Map.entry("endpoint", String.format("secretsmanager.%s.%s", currentGetRegion.region(),current.dnsSuffix()))
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   postgres-rotator:
///     type: aws:serverlessrepository:CloudFormationStack
///     properties:
///       name: postgres-rotator
///       applicationId: arn:aws:serverlessrepo:us-east-1:297356227824:applications/SecretsManagerRDSPostgreSQLRotationSingleUser
///       capabilities:
///         - CAPABILITY_IAM
///         - CAPABILITY_RESOURCE_POLICY
///       parameters:
///         functionName: func-postgres-rotator
///         endpoint: secretsmanager.${currentGetRegion.region}.${current.dnsSuffix}
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getPartition
///       arguments: {}
///   currentGetRegion:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Serverless Application Repository Stack using the CloudFormation Stack name (with or without the `serverlessrepo-` prefix) or the CloudFormation Stack ID. For example:
///
/// ```sh
/// $ pulumi import aws:serverlessrepository/cloudFormationStack:CloudFormationStack example serverlessrepo-postgres-rotator
/// ```
class CloudFormationStack extends pulumi.CustomResource {
  /// ARN of the application from the Serverless Application Repository.
  late final pulumi.Output<String> applicationId;

  /// List of capabilities. Valid values are `CAPABILITY_IAM`, `CAPABILITY_NAMED_IAM`, `CAPABILITY_RESOURCE_POLICY`, or `CAPABILITY_AUTO_EXPAND`. If the application contains IAM resources, IAM resources with custom names, resource-based policies, or nested applications, the corresponding capability must be specified. If omitted, the value applied by AWS is tracked in state.
  late final pulumi.Output<List<String>> capabilities;

  /// Name of the stack to create. The resource deployed in AWS will be prefixed with `serverlessrepo-`
  late final pulumi.Output<String> name;

  /// Map of outputs from the stack.
  late final pulumi.Output<Map<String, String>> outputs;

  /// Map of Parameter structures that specify input parameters for the stack.
  late final pulumi.Output<Map<String, String>> parameters;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Version of the application to deploy. If not supplied, deploys the latest version.
  late final pulumi.Output<String> semanticVersion;

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [CloudFormationStack].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CloudFormationStack]. {@macro pulumi_serverlessrepository_cloud_formation_stack_cloud_formation_stack_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CloudFormationStack(
    String name, {
    CloudFormationStackArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:serverlessrepository/cloudFormationStack:CloudFormationStack',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    applicationId = registerOutput<String>('applicationId');
    capabilities = registerOutput<List<String>>(
      'capabilities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    outputs = registerOutput<Map<String, String>>(
      'outputs',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    parameters = registerOutput<Map<String, String>>(
      'parameters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
    semanticVersion = registerOutput<String>('semanticVersion');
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

  /// Gets an existing [CloudFormationStack] resource's state with the given [name] and [id].
  static CloudFormationStack get(
    String name,
    pulumi.Input<String> id, {
    CloudFormationStackState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CloudFormationStack._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CloudFormationStack._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:serverlessrepository/cloudFormationStack:CloudFormationStack',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applicationId = registerOutput<String>('applicationId');
    capabilities = registerOutput<List<String>>(
      'capabilities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    outputs = registerOutput<Map<String, String>>(
      'outputs',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    parameters = registerOutput<Map<String, String>>(
      'parameters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
    semanticVersion = registerOutput<String>('semanticVersion');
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

  /// Creates a typed reference to an existing [CloudFormationStack] resource.
  CloudFormationStack.reference(String urn)
    : super(
        'aws:serverlessrepository/cloudFormationStack:CloudFormationStack',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applicationId = registerOutput<String>('applicationId');
    capabilities = registerOutput<List<String>>(
      'capabilities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    outputs = registerOutput<Map<String, String>>(
      'outputs',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    parameters = registerOutput<Map<String, String>>(
      'parameters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
    semanticVersion = registerOutput<String>('semanticVersion');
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
