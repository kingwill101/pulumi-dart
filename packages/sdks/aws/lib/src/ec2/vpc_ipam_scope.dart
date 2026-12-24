import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_scope_args.dart';
import 'vpc_ipam_scope_state.dart';

/// Creates a scope for AWS IPAM.
///
/// ## Example Usage
///
/// Basic usage:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getRegion({});
/// const example = new aws.ec2.VpcIpam("example", {operatingRegions: [{
///     regionName: current.then(current => current.region),
/// }]});
/// const exampleVpcIpamScope = new aws.ec2.VpcIpamScope("example", {
///     ipamId: example.id,
///     description: "Another Scope",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_region()
/// example = aws.ec2.VpcIpam("example", operating_regions=[{
///     "region_name": current.region,
/// }])
/// example_vpc_ipam_scope = aws.ec2.VpcIpamScope("example",
///     ipam_id=example.id,
///     description="Another Scope")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetRegion.Invoke();
///
///     var example = new Aws.Ec2.VpcIpam("example", new()
///     {
///         OperatingRegions = new[]
///         {
///             new Aws.Ec2.Inputs.VpcIpamOperatingRegionArgs
///             {
///                 RegionName = current.Apply(getRegionResult => getRegionResult.Region),
///             },
///         },
///     });
///
///     var exampleVpcIpamScope = new Aws.Ec2.VpcIpamScope("example", new()
///     {
///         IpamId = example.Id,
///         Description = "Another Scope",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example, err := ec2.NewVpcIpam(ctx, "example", &ec2.VpcIpamArgs{
/// 			OperatingRegions: ec2.VpcIpamOperatingRegionArray{
/// 				&ec2.VpcIpamOperatingRegionArgs{
/// 					RegionName: pulumi.String(current.Region),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewVpcIpamScope(ctx, "example", &ec2.VpcIpamScopeArgs{
/// 			IpamId:      example.ID(),
/// 			Description: pulumi.String("Another Scope"),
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
/// data "aws_region" "current" {
/// }
///
/// resource "aws_ec2_vpc_ipam" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   operating_regions {
///     region_name = data.aws_region.current.region
///   }
/// }
/// resource "aws_ec2_vpc_ipam_scope" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ipam_id     = aws_ec2_vpc_ipam.example.id
///   description = "Another Scope"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.ec2.VpcIpam;
/// import com.pulumi.aws.ec2.VpcIpamArgs;
/// import com.pulumi.aws.ec2.inputs.VpcIpamOperatingRegionArgs;
/// import com.pulumi.aws.ec2.VpcIpamScope;
/// import com.pulumi.aws.ec2.VpcIpamScopeArgs;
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
///         final var current = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         var example = new VpcIpam("example", VpcIpamArgs.builder()
///             .operatingRegions(VpcIpamOperatingRegionArgs.builder()
///                 .regionName(current.region())
///                 .build())
///             .build());
///
///         var exampleVpcIpamScope = new VpcIpamScope("exampleVpcIpamScope", VpcIpamScopeArgs.builder()
///             .ipamId(example.id())
///             .description("Another Scope")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:VpcIpam
///     properties:
///       operatingRegions:
///         - regionName: ${current.region}
///   exampleVpcIpamScope:
///     type: aws:ec2:VpcIpamScope
///     name: example
///     properties:
///       ipamId: ${example.id}
///       description: Another Scope
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import IPAMs using the `scopeId`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/vpcIpamScope:VpcIpamScope example ipam-scope-0513c69f283d11dfb
/// ```
class VpcIpamScope extends pulumi.CustomResource {
  /// ARN of the scope.
  late final pulumi.Output<String> arn;

  /// Description for the scope you're creating.
  late final pulumi.Output<String?> description;

  /// ARN of the IPAM for which you're creating this scope.
  late final pulumi.Output<String> ipamArn;

  /// ID of the IPAM for which you're creating this scope.
  late final pulumi.Output<String> ipamId;

  /// Type of the scope.
  late final pulumi.Output<String> ipamScopeType;

  /// Whether the scope is the default scope.
  late final pulumi.Output<bool> isDefault;

  /// Number of pools in the scope.
  late final pulumi.Output<int> poolCount;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [VpcIpamScope].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VpcIpamScope]. {@macro pulumi_ec2_vpc_ipam_scope_vpc_ipam_scope_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VpcIpamScope(
    String name, {
    VpcIpamScopeArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcIpamScope:VpcIpamScope',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    ipamArn = registerOutput<String>('ipamArn');
    ipamId = registerOutput<String>('ipamId');
    ipamScopeType = registerOutput<String>('ipamScopeType');
    isDefault = registerOutput<bool>('isDefault');
    poolCount = registerOutput<int>('poolCount');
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

  /// Gets an existing [VpcIpamScope] resource's state with the given [name] and [id].
  static VpcIpamScope get(
    String name,
    pulumi.Input<String> id, {
    VpcIpamScopeState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VpcIpamScope._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VpcIpamScope._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcIpamScope:VpcIpamScope',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    ipamArn = registerOutput<String>('ipamArn');
    ipamId = registerOutput<String>('ipamId');
    ipamScopeType = registerOutput<String>('ipamScopeType');
    isDefault = registerOutput<bool>('isDefault');
    poolCount = registerOutput<int>('poolCount');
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

  /// Creates a typed reference to an existing [VpcIpamScope] resource.
  VpcIpamScope.reference(String urn)
    : super(
        'aws:ec2/vpcIpamScope:VpcIpamScope',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    ipamArn = registerOutput<String>('ipamArn');
    ipamId = registerOutput<String>('ipamId');
    ipamScopeType = registerOutput<String>('ipamScopeType');
    isDefault = registerOutput<bool>('isDefault');
    poolCount = registerOutput<int>('poolCount');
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
