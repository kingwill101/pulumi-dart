import 'package:pulumi/pulumi.dart' as pulumi;
import 'hsm_args.dart';
import 'hsm_state.dart';

/// Creates an HSM module in Amazon CloudHSM v2 cluster.
///
/// ## Example Usage
///
/// ### Basic Usage
///
/// The following example below creates an HSM module in CloudHSM cluster.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const cluster = aws.cloudhsmv2.getCluster({
///     clusterId: cloudhsmClusterId,
/// });
/// const cloudhsmV2Hsm = new aws.cloudhsmv2.Hsm("cloudhsm_v2_hsm", {
///     subnetId: cluster.then(cluster => cluster.subnetIds?.[0]),
///     clusterId: cluster.then(cluster => cluster.clusterId),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// cluster = aws.cloudhsmv2.get_cluster(cluster_id=cloudhsm_cluster_id)
/// cloudhsm_v2_hsm = aws.cloudhsmv2.Hsm("cloudhsm_v2_hsm",
///     subnet_id=cluster.subnet_ids[0],
///     cluster_id=cluster.cluster_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var cluster = Aws.CloudHsmV2.GetCluster.Invoke(new()
///     {
///         ClusterId = cloudhsmClusterId,
///     });
///
///     var cloudhsmV2Hsm = new Aws.CloudHsmV2.Hsm("cloudhsm_v2_hsm", new()
///     {
///         SubnetId = cluster.Apply(getClusterResult => getClusterResult.SubnetIds[0]),
///         ClusterId = cluster.Apply(getClusterResult => getClusterResult.ClusterId),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cloudhsmv2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		cluster, err := cloudhsmv2.LookupCluster(ctx, &cloudhsmv2.LookupClusterArgs{
/// 			ClusterId: cloudhsmClusterId,
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = cloudhsmv2.NewHsm(ctx, "cloudhsm_v2_hsm", &cloudhsmv2.HsmArgs{
/// 			SubnetId:  pulumi.String(cluster.SubnetIds[0]),
/// 			ClusterId: pulumi.String(cluster.ClusterId),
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
/// data "aws_cloudhsmv2_cluster" "cluster" {
///   cluster_id = cloudhsmClusterId
/// }
///
/// resource "aws_cloudhsmv2_hsm" "cloudhsm_v2_hsm" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   subnet_id  = data.aws_cloudhsmv2_cluster.cluster.subnet_ids[0]
///   cluster_id = data.aws_cloudhsmv2_cluster.cluster.cluster_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cloudhsmv2.Cloudhsmv2Functions;
/// import com.pulumi.aws.cloudhsmv2.inputs.GetClusterArgs;
/// import com.pulumi.aws.cloudhsmv2.Hsm;
/// import com.pulumi.aws.cloudhsmv2.HsmArgs;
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
///         final var cluster = Cloudhsmv2Functions.getCluster(GetClusterArgs.builder()
///             .clusterId(cloudhsmClusterId)
///             .build());
///
///         var cloudhsmV2Hsm = new Hsm("cloudhsmV2Hsm", HsmArgs.builder()
///             .subnetId(cluster.subnetIds()[0])
///             .clusterId(cluster.clusterId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   cloudhsmV2Hsm:
///     type: aws:cloudhsmv2:Hsm
///     name: cloudhsm_v2_hsm
///     properties:
///       subnetId: ${cluster.subnetIds[0]}
///       clusterId: ${cluster.clusterId}
/// variables:
///   cluster:
///     fn::invoke:
///       function: aws:cloudhsmv2:getCluster
///       arguments:
///         clusterId: ${cloudhsmClusterId}
/// ```
///
///
/// ### Cluster Certificate Signing Request
///
/// A cluster's certificate signing request (CSR) is only available after the first HSM is added to the cluster. This example creates a cluster and its first HSM, then reads the CSR with the `aws.cloudhsmv2.Cluster` data source. Sign the CSR and initialize the cluster outside of Terraform.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const exampleCluster = new aws.cloudhsmv2.Cluster("example", {
///     hsmType: "hsm2m.medium",
///     mode: "FIPS",
///     subnetIds: [
///         example1.id,
///         example2.id,
///     ],
/// });
/// const exampleHsm = new aws.cloudhsmv2.Hsm("example", {
///     clusterId: exampleCluster.clusterId,
///     subnetId: example1.id,
/// });
/// const example = aws.cloudhsmv2.getClusterOutput({
///     clusterId: exampleCluster.clusterId,
/// });
/// export const clusterCsr = example.apply(example => example.clusterCertificates?.[0]?.clusterCsr);
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example_cluster = aws.cloudhsmv2.Cluster("example",
///     hsm_type="hsm2m.medium",
///     mode="FIPS",
///     subnet_ids=[
///         example1["id"],
///         example2["id"],
///     ])
/// example_hsm = aws.cloudhsmv2.Hsm("example",
///     cluster_id=example_cluster.cluster_id,
///     subnet_id=example1["id"])
/// example = aws.cloudhsmv2.get_cluster_output(cluster_id=example_cluster.cluster_id)
/// pulumi.export("clusterCsr", example.cluster_certificates[0].cluster_csr)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleCluster = new Aws.CloudHsmV2.Cluster("example", new()
///     {
///         HsmType = "hsm2m.medium",
///         Mode = "FIPS",
///         SubnetIds = new[]
///         {
///             example1.Id,
///             example2.Id,
///         },
///     });
///
///     var exampleHsm = new Aws.CloudHsmV2.Hsm("example", new()
///     {
///         ClusterId = exampleCluster.ClusterId,
///         SubnetId = example1.Id,
///     });
///
///     var example = Aws.CloudHsmV2.GetCluster.Invoke(new()
///     {
///         ClusterId = exampleCluster.ClusterId,
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["clusterCsr"] = example.Apply(getClusterResult => getClusterResult.ClusterCertificates[0]?.ClusterCsr),
///     };
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cloudhsmv2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		exampleCluster, err := cloudhsmv2.NewCluster(ctx, "example", &cloudhsmv2.ClusterArgs{
/// 			HsmType: pulumi.String("hsm2m.medium"),
/// 			Mode:    pulumi.String("FIPS"),
/// 			SubnetIds: pulumi.StringArray{
/// 				example1.Id,
/// 				example2.Id,
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = cloudhsmv2.NewHsm(ctx, "example", &cloudhsmv2.HsmArgs{
/// 			ClusterId: exampleCluster.ClusterId,
/// 			SubnetId:  pulumi.Any(example1.Id),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example := cloudhsmv2.LookupClusterOutput(ctx, cloudhsmv2.GetClusterOutputArgs{
/// 			ClusterId: exampleCluster.ClusterId,
/// 		}, nil)
/// 		ctx.Export("clusterCsr", example.ApplyT(func(example cloudhsmv2.GetClusterResult) (*string, error) {
/// 			return example.ClusterCertificates[0].ClusterCsr, nil
/// 		}).(pulumi.StringPtrOutput))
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
/// data "aws_cloudhsmv2_cluster" "example" {
///   cluster_id = aws_cloudhsmv2_cluster.example.cluster_id
/// }
///
/// resource "aws_cloudhsmv2_cluster" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   hsm_type   = "hsm2m.medium"
///   mode       = "FIPS"
///   subnet_ids = [example1.id, example2.id]
/// }
/// resource "aws_cloudhsmv2_hsm" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cluster_id = aws_cloudhsmv2_cluster.example.cluster_id
///   subnet_id  = example1.id
/// }
/// output "clusterCsr" {
///   value = data.aws_cloudhsmv2_cluster.example.cluster_certificates[0].cluster_csr
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cloudhsmv2.Cluster;
/// import com.pulumi.aws.cloudhsmv2.ClusterArgs;
/// import com.pulumi.aws.cloudhsmv2.Hsm;
/// import com.pulumi.aws.cloudhsmv2.HsmArgs;
/// import com.pulumi.aws.cloudhsmv2.Cloudhsmv2Functions;
/// import com.pulumi.aws.cloudhsmv2.inputs.GetClusterArgs;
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
///         var exampleCluster = new Cluster("exampleCluster", ClusterArgs.builder()
///             .hsmType("hsm2m.medium")
///             .mode("FIPS")
///             .subnetIds(
///                 example1.get("id"),
///                 example2.get("id"))
///             .build());
///
///         var exampleHsm = new Hsm("exampleHsm", HsmArgs.builder()
///             .clusterId(exampleCluster.clusterId())
///             .subnetId(example1.get("id"))
///             .build());
///
///         final var example = Cloudhsmv2Functions.getCluster(GetClusterArgs.builder()
///             .clusterId(exampleCluster.clusterId())
///             .build());
///
///         ctx.export("clusterCsr", example.applyValue(_example -> _example.clusterCertificates().get(0).clusterCsr()));
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleCluster:
///     type: aws:cloudhsmv2:Cluster
///     name: example
///     properties:
///       hsmType: hsm2m.medium
///       mode: FIPS
///       subnetIds:
///         - ${example1.id}
///         - ${example2.id}
///   exampleHsm:
///     type: aws:cloudhsmv2:Hsm
///     name: example
///     properties:
///       clusterId: ${exampleCluster.clusterId}
///       subnetId: ${example1.id}
/// variables:
///   example:
///     fn::invoke:
///       function: aws:cloudhsmv2:getCluster
///       arguments:
///         clusterId: ${exampleCluster.clusterId}
/// outputs:
///   clusterCsr: ${example.clusterCertificates[0].clusterCsr}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import HSM modules using their HSM ID. For example:
///
/// ```sh
/// $ pulumi import aws:cloudhsmv2/hsm:Hsm bar hsm-quo8dahtaca
/// ```
class Hsm extends pulumi.CustomResource {
  /// The IDs of AZ in which HSM module will be located. Conflicts with `subnetId`.
  late final pulumi.Output<String> availabilityZone;
  /// The ID of Cloud HSM v2 cluster to which HSM will be added.
  late final pulumi.Output<String> clusterId;
  /// The ID of the ENI interface allocated for HSM module.
  late final pulumi.Output<String> hsmEniId;
  /// The ID of the HSM module.
  late final pulumi.Output<String> hsmId;
  /// The state of the HSM module.
  late final pulumi.Output<String> hsmState;
  /// The IP address of HSM module. Must be within the CIDR of selected subnet.
  ///
  /// &gt; **NOTE:** Either `subnetId` or `availabilityZone` must be specified.
  late final pulumi.Output<String> ipAddress;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// The ID of subnet in which HSM module will be located. Conflicts with `availabilityZone`.
  late final pulumi.Output<String> subnetId;

  /// Creates a new [Hsm].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Hsm]. {@macro pulumi_cloudhsmv2_hsm_hsm_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Hsm(
    String name, {
    HsmArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudhsmv2/hsm:Hsm',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    availabilityZone = registerOutput<String>('availabilityZone');
    clusterId = registerOutput<String>('clusterId');
    hsmEniId = registerOutput<String>('hsmEniId');
    hsmId = registerOutput<String>('hsmId');
    hsmState = registerOutput<String>('hsmState');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
    subnetId = registerOutput<String>('subnetId');
  }

  /// Gets an existing [Hsm] resource's state with the given [name] and [id].
  static Hsm get(
    String name,
    pulumi.Input<String> id, {
    HsmState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Hsm._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Hsm._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudhsmv2/hsm:Hsm',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    availabilityZone = registerOutput<String>('availabilityZone');
    clusterId = registerOutput<String>('clusterId');
    hsmEniId = registerOutput<String>('hsmEniId');
    hsmId = registerOutput<String>('hsmId');
    hsmState = registerOutput<String>('hsmState');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
    subnetId = registerOutput<String>('subnetId');
  }

  /// Creates a typed reference to an existing [Hsm] resource.
  Hsm.reference(String urn)
    : super(
        'aws:cloudhsmv2/hsm:Hsm',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    availabilityZone = registerOutput<String>('availabilityZone');
    clusterId = registerOutput<String>('clusterId');
    hsmEniId = registerOutput<String>('hsmEniId');
    hsmId = registerOutput<String>('hsmId');
    hsmState = registerOutput<String>('hsmState');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
    subnetId = registerOutput<String>('subnetId');
  }
}
