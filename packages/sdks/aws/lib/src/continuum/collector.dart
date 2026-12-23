import 'package:pulumi/pulumi.dart' as pulumi;
import 'collector_args.dart';
import 'collector_kubernetes_cluster_role.dart';
import 'collector_state.dart';
import 'collector_timeouts.dart';

/// Manages the AWS Continuum collector for an account and Region. The collector provisions an AWS Config service-linked recorder, a versioned S3 bucket and a KMS key that Continuum uses to gather infrastructure context. Each account can have one collector per Region.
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
/// const example = new aws.continuum.Collector("example", {});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.continuum.Collector("example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Continuum.Collector("example");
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
/// 		_, err := continuum.NewCollector(ctx, "example", nil)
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
/// resource "aws_continuum_collector" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.continuum.Collector;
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
///         var example = new Collector("example");
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:continuum:Collector
/// ```
///
///
/// ### With Kubernetes Cluster Role
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.continuum.Collector("example", {kubernetesClusterRole: {
///     roleArn: exampleAwsIamRole.arn,
///     externalId: "example-external-id",
/// }});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.continuum.Collector("example", kubernetes_cluster_role={
///     "role_arn": example_aws_iam_role["arn"],
///     "external_id": "example-external-id",
/// })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Continuum.Collector("example", new()
///     {
///         KubernetesClusterRole = new Aws.Continuum.Inputs.CollectorKubernetesClusterRoleArgs
///         {
///             RoleArn = exampleAwsIamRole.Arn,
///             ExternalId = "example-external-id",
///         },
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
/// 		_, err := continuum.NewCollector(ctx, "example", &continuum.CollectorArgs{
/// 			KubernetesClusterRole: &continuum.CollectorKubernetesClusterRoleArgs{
/// 				RoleArn:    pulumi.Any(exampleAwsIamRole.Arn),
/// 				ExternalId: pulumi.String("example-external-id"),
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
/// resource "aws_continuum_collector" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   kubernetes_cluster_role {
///     role_arn    = exampleAwsIamRole.arn
///     external_id = "example-external-id"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.continuum.Collector;
/// import com.pulumi.aws.continuum.CollectorArgs;
/// import com.pulumi.aws.continuum.inputs.CollectorKubernetesClusterRoleArgs;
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
///         var example = new Collector("example", CollectorArgs.builder()
///             .kubernetesClusterRole(CollectorKubernetesClusterRoleArgs.builder()
///                 .roleArn(exampleAwsIamRole.get("arn"))
///                 .externalId("example-external-id")
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:continuum:Collector
///     properties:
///       kubernetesClusterRole:
///         roleArn: ${exampleAwsIamRole.arn}
///         externalId: example-external-id
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `collectorId` (String) ID of the collector.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import `aws.continuum.Collector` using the `collectorId`. For example:
///
/// ```sh
/// $ pulumi import aws:continuum/collector:Collector example abcdef1234567890
/// ```
class Collector extends pulumi.CustomResource {
  /// ARN of the collector.
  late final pulumi.Output<String> collectorArn;
  /// ID of the collector.
  late final pulumi.Output<String> collectorId;
  /// ARN of the AWS Config recorder that the collector provisioned.
  late final pulumi.Output<String> configRecorderArn;
  /// Time the collector was created.
  late final pulumi.Output<String> createdAt;
  /// IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  late final pulumi.Output<CollectorKubernetesClusterRole?> kubernetesClusterRole;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Collector status: `ACTIVE` or `PENDING_DELETION`.
  late final pulumi.Output<String> status;
  late final pulumi.Output<CollectorTimeouts?> timeouts;
  /// Collector type. Valid values are `AWS_COLLECTOR`.
  late final pulumi.Output<String> type;
  /// Time the collector was last updated.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Collector].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Collector]. {@macro pulumi_continuum_collector_collector_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Collector(
    String name, {
    CollectorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:continuum/collector:Collector',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    collectorArn = registerOutput<String>('collectorArn');
    collectorId = registerOutput<String>('collectorId');
    configRecorderArn = registerOutput<String>('configRecorderArn');
    createdAt = registerOutput<String>('createdAt');
    kubernetesClusterRole = registerOutput<CollectorKubernetesClusterRole?>('kubernetesClusterRole', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorKubernetesClusterRole.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    timeouts = registerOutput<CollectorTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Collector] resource's state with the given [name] and [id].
  static Collector get(
    String name,
    pulumi.Input<String> id, {
    CollectorState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Collector._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Collector._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:continuum/collector:Collector',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    collectorArn = registerOutput<String>('collectorArn');
    collectorId = registerOutput<String>('collectorId');
    configRecorderArn = registerOutput<String>('configRecorderArn');
    createdAt = registerOutput<String>('createdAt');
    kubernetesClusterRole = registerOutput<CollectorKubernetesClusterRole?>('kubernetesClusterRole', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorKubernetesClusterRole.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    timeouts = registerOutput<CollectorTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Collector] resource.
  Collector.reference(String urn)
    : super(
        'aws:continuum/collector:Collector',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    collectorArn = registerOutput<String>('collectorArn');
    collectorId = registerOutput<String>('collectorId');
    configRecorderArn = registerOutput<String>('configRecorderArn');
    createdAt = registerOutput<String>('createdAt');
    kubernetesClusterRole = registerOutput<CollectorKubernetesClusterRole?>('kubernetesClusterRole', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorKubernetesClusterRole.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    status = registerOutput<String>('status');
    timeouts = registerOutput<CollectorTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return CollectorTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
