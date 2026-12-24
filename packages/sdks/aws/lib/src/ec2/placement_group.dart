import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_group_args.dart';
import 'placement_group_state.dart';

/// Provides an EC2 placement group. Read more about placement groups
/// in [AWS Docs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html).
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const web = new aws.ec2.PlacementGroup("web", {
///     name: "hunky-dory-pg",
///     strategy: aws.ec2.PlacementStrategy.Cluster,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// web = aws.ec2.PlacementGroup("web",
///     name="hunky-dory-pg",
///     strategy=aws.ec2.PlacementStrategy.CLUSTER)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var web = new Aws.Ec2.PlacementGroup("web", new()
///     {
///         Name = "hunky-dory-pg",
///         Strategy = Aws.Ec2.PlacementStrategy.Cluster,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ec2.NewPlacementGroup(ctx, "web", &ec2.PlacementGroupArgs{
/// 			Name:     pulumi.String("hunky-dory-pg"),
/// 			Strategy: pulumi.String(ec2.PlacementStrategyCluster),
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
/// resource "aws_ec2_placement_group" "web" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name     = "hunky-dory-pg"
///   strategy = "cluster"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.PlacementGroup;
/// import com.pulumi.aws.ec2.PlacementGroupArgs;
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
///         var web = new PlacementGroup("web", PlacementGroupArgs.builder()
///             .name("hunky-dory-pg")
///             .strategy(com.pulumi.aws.ec2.enums.PlacementStrategy.Cluster)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   web:
///     type: aws:ec2:PlacementGroup
///     properties:
///       name: hunky-dory-pg
///       strategy: cluster
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import placement groups using the `name`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/placementGroup:PlacementGroup prod_pg production-placement-group
/// ```
class PlacementGroup extends pulumi.CustomResource {
  /// ARN of the placement group.
  late final pulumi.Output<String> arn;

  /// Name of the placement group.
  late final pulumi.Output<String> name;

  /// Number of partitions to create in the placement group. Can only be specified when the `strategy` is set to `partition`. Must be at least `1`. (default is `2`).
  late final pulumi.Output<int> partitionCount;

  /// ID of the placement group.
  late final pulumi.Output<String> placementGroupId;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// How placement groups spread instances. Can only be used when the `strategy` is set to `spread`. Can be `host` or `rack`. `host` can only be used for Outpost placement groups. Defaults to `rack`.
  late final pulumi.Output<String> spreadLevel;

  /// Placement strategy. Can be `cluster`, `partition` or `spread`.
  late final pulumi.Output<String> strategy;

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [PlacementGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PlacementGroup]. {@macro pulumi_ec2_placement_group_placement_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PlacementGroup(
    String name, {
    PlacementGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/placementGroup:PlacementGroup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    partitionCount = registerOutput<int>('partitionCount');
    placementGroupId = registerOutput<String>('placementGroupId');
    region = registerOutput<String>('region');
    spreadLevel = registerOutput<String>('spreadLevel');
    strategy = registerOutput<String>('strategy');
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

  /// Gets an existing [PlacementGroup] resource's state with the given [name] and [id].
  static PlacementGroup get(
    String name,
    pulumi.Input<String> id, {
    PlacementGroupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PlacementGroup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PlacementGroup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/placementGroup:PlacementGroup',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    partitionCount = registerOutput<int>('partitionCount');
    placementGroupId = registerOutput<String>('placementGroupId');
    region = registerOutput<String>('region');
    spreadLevel = registerOutput<String>('spreadLevel');
    strategy = registerOutput<String>('strategy');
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

  /// Creates a typed reference to an existing [PlacementGroup] resource.
  PlacementGroup.reference(String urn)
    : super(
        'aws:ec2/placementGroup:PlacementGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    name = registerOutput<String>('name');
    partitionCount = registerOutput<int>('partitionCount');
    placementGroupId = registerOutput<String>('placementGroupId');
    region = registerOutput<String>('region');
    spreadLevel = registerOutput<String>('spreadLevel');
    strategy = registerOutput<String>('strategy');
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
