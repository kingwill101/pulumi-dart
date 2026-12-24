import 'package:pulumi/pulumi.dart' as pulumi;

import 'protection_group_args.dart';
import 'protection_group_state.dart';

/// Creates a grouping of protected resources so they can be handled as a collective.
/// This resource grouping improves the accuracy of detection and reduces false positives. For more information see
/// [Managing AWS Shield Advanced protection groups](https://docs.aws.amazon.com/waf/latest/developerguide/manage-protection-group.html)
///
/// ## Example Usage
///
/// ### Create protection group for all resources
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.shield.ProtectionGroup("example", {
///     protectionGroupId: "example",
///     aggregation: "MAX",
///     pattern: "ALL",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.shield.ProtectionGroup("example",
///     protection_group_id="example",
///     aggregation="MAX",
///     pattern="ALL")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Shield.ProtectionGroup("example", new()
///     {
///         ProtectionGroupId = "example",
///         Aggregation = "MAX",
///         Pattern = "ALL",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/shield"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := shield.NewProtectionGroup(ctx, "example", &shield.ProtectionGroupArgs{
/// 			ProtectionGroupId: pulumi.String("example"),
/// 			Aggregation:       pulumi.String("MAX"),
/// 			Pattern:           pulumi.String("ALL"),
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
/// resource "aws_shield_protection_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   protection_group_id = "example"
///   aggregation         = "MAX"
///   pattern             = "ALL"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.shield.ProtectionGroup;
/// import com.pulumi.aws.shield.ProtectionGroupArgs;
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
///         var example = new ProtectionGroup("example", ProtectionGroupArgs.builder()
///             .protectionGroupId("example")
///             .aggregation("MAX")
///             .pattern("ALL")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:shield:ProtectionGroup
///     properties:
///       protectionGroupId: example
///       aggregation: MAX
///       pattern: ALL
/// ```
///
///
/// ### Create protection group for arbitrary number of resources
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getRegion({});
/// const currentGetCallerIdentity = aws.getCallerIdentity({});
/// const example = new aws.ec2.Eip("example", {domain: "vpc"});
/// const exampleProtection = new aws.shield.Protection("example", {
///     name: "example",
///     resourceArn: pulumi.all([current, currentGetCallerIdentity, example.id]).apply(([current, currentGetCallerIdentity, id]) => `arn:aws:ec2:${current.region}:${currentGetCallerIdentity.accountId}:eip-allocation/${id}`),
/// });
/// const exampleProtectionGroup = new aws.shield.ProtectionGroup("example", {
///     protectionGroupId: "example",
///     aggregation: "MEAN",
///     pattern: "ARBITRARY",
///     members: [pulumi.all([current, currentGetCallerIdentity, example.id]).apply(([current, currentGetCallerIdentity, id]) => `arn:aws:ec2:${current.region}:${currentGetCallerIdentity.accountId}:eip-allocation/${id}`)],
/// }, {
///     dependsOn: [exampleProtection],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_region()
/// current_get_caller_identity = aws.get_caller_identity()
/// example = aws.ec2.Eip("example", domain="vpc")
/// example_protection = aws.shield.Protection("example",
///     name="example",
///     resource_arn=example.id.apply(lambda id: f"arn:aws:ec2:{current.region}:{current_get_caller_identity.account_id}:eip-allocation/{id}"))
/// example_protection_group = aws.shield.ProtectionGroup("example",
///     protection_group_id="example",
///     aggregation="MEAN",
///     pattern="ARBITRARY",
///     members=[example.id.apply(lambda id: f"arn:aws:ec2:{current.region}:{current_get_caller_identity.account_id}:eip-allocation/{id}")],
///     opts = pulumi.ResourceOptions(depends_on=[example_protection]))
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
///     var currentGetCallerIdentity = Aws.GetCallerIdentity.Invoke();
///
///     var example = new Aws.Ec2.Eip("example", new()
///     {
///         Domain = "vpc",
///     });
///
///     var exampleProtection = new Aws.Shield.Protection("example", new()
///     {
///         Name = "example",
///         ResourceArn = Output.Tuple(current, currentGetCallerIdentity, example.Id).Apply(values =>
///         {
///             var current = values.Item1;
///             var currentGetCallerIdentity = values.Item2;
///             var id = values.Item3;
///             return $"arn:aws:ec2:{current.Apply(getRegionResult => getRegionResult.Region)}:{currentGetCallerIdentity.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId)}:eip-allocation/{id}";
///         }),
///     });
///
///     var exampleProtectionGroup = new Aws.Shield.ProtectionGroup("example", new()
///     {
///         ProtectionGroupId = "example",
///         Aggregation = "MEAN",
///         Pattern = "ARBITRARY",
///         Members = new[]
///         {
///             Output.Tuple(current, currentGetCallerIdentity, example.Id).Apply(values =>
///             {
///                 var current = values.Item1;
///                 var currentGetCallerIdentity = values.Item2;
///                 var id = values.Item3;
///                 return $"arn:aws:ec2:{current.Apply(getRegionResult => getRegionResult.Region)}:{currentGetCallerIdentity.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId)}:eip-allocation/{id}";
///             }),
///         },
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             exampleProtection,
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
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/shield"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetCallerIdentity, err := aws.GetCallerIdentity(ctx, &aws.GetCallerIdentityArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example, err := ec2.NewEip(ctx, "example", &ec2.EipArgs{
/// 			Domain: pulumi.String("vpc"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleProtection, err := shield.NewProtection(ctx, "example", &shield.ProtectionArgs{
/// 			Name: pulumi.String("example"),
/// 			ResourceArn: example.ID().ApplyT(func(id pulumi.ID) (string, error) {
/// 				return fmt.Sprintf("arn:aws:ec2:%v:%v:eip-allocation/%v", current.Region, currentGetCallerIdentity.AccountId, id), nil
/// 			}).(pulumi.StringOutput),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = shield.NewProtectionGroup(ctx, "example", &shield.ProtectionGroupArgs{
/// 			ProtectionGroupId: pulumi.String("example"),
/// 			Aggregation:       pulumi.String("MEAN"),
/// 			Pattern:           pulumi.String("ARBITRARY"),
/// 			Members: pulumi.StringArray{
/// 				example.ID().ApplyT(func(id pulumi.ID) (string, error) {
/// 					return fmt.Sprintf("arn:aws:ec2:%v:%v:eip-allocation/%v", current.Region, currentGetCallerIdentity.AccountId, id), nil
/// 				}).(pulumi.StringOutput),
/// 			},
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			exampleProtection,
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
/// data "aws_region" "current" {
/// }
/// data "aws_caller_identity" "currentGetCallerIdentity" {
/// }
///
/// resource "aws_ec2_eip" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   domain = "vpc"
/// }
/// resource "aws_shield_protection" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name         = "example"
///   resource_arn ="arn:aws:ec2:${data.aws_region.current.region}:${data.aws_caller_identity.currentGetCallerIdentity.account_id}:eip-allocation/${aws_ec2_eip.example.id}"
/// }
/// resource "aws_shield_protection_group" "example" {
///   depends_on = [aws_shield_protection.example]
///   lifecycle {
///     create_before_destroy = true
///   }
///   protection_group_id = "example"
///   aggregation         = "MEAN"
///   pattern             = "ARBITRARY"
///   members             = ["arn:aws:ec2:${data.aws_region.current.region}:${data.aws_caller_identity.currentGetCallerIdentity.account_id}:eip-allocation/${aws_ec2_eip.example.id}"]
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
/// import com.pulumi.aws.inputs.GetCallerIdentityArgs;
/// import com.pulumi.aws.ec2.Eip;
/// import com.pulumi.aws.ec2.EipArgs;
/// import com.pulumi.aws.shield.Protection;
/// import com.pulumi.aws.shield.ProtectionArgs;
/// import com.pulumi.aws.shield.ProtectionGroup;
/// import com.pulumi.aws.shield.ProtectionGroupArgs;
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
///         final var current = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         final var currentGetCallerIdentity = AwsFunctions.getCallerIdentity(GetCallerIdentityArgs.builder()
///             .build());
///
///         var example = new Eip("example", EipArgs.builder()
///             .domain("vpc")
///             .build());
///
///         var exampleProtection = new Protection("exampleProtection", ProtectionArgs.builder()
///             .name("example")
///             .resourceArn(example.id().applyValue(_id -> String.format("arn:aws:ec2:%s:%s:eip-allocation/%s", current.region(),currentGetCallerIdentity.accountId(),_id)))
///             .build());
///
///         var exampleProtectionGroup = new ProtectionGroup("exampleProtectionGroup", ProtectionGroupArgs.builder()
///             .protectionGroupId("example")
///             .aggregation("MEAN")
///             .pattern("ARBITRARY")
///             .members(example.id().applyValue(_id -> String.format("arn:aws:ec2:%s:%s:eip-allocation/%s", current.region(),currentGetCallerIdentity.accountId(),_id)))
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(exampleProtection)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:Eip
///     properties:
///       domain: vpc
///   exampleProtection:
///     type: aws:shield:Protection
///     name: example
///     properties:
///       name: example
///       resourceArn: arn:aws:ec2:${current.region}:${currentGetCallerIdentity.accountId}:eip-allocation/${example.id}
///   exampleProtectionGroup:
///     type: aws:shield:ProtectionGroup
///     name: example
///     properties:
///       protectionGroupId: example
///       aggregation: MEAN
///       pattern: ARBITRARY
///       members:
///         - arn:aws:ec2:${current.region}:${currentGetCallerIdentity.accountId}:eip-allocation/${example.id}
///     options:
///       dependsOn:
///         - ${exampleProtection}
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
///   currentGetCallerIdentity:
///     fn::invoke:
///       function: aws:getCallerIdentity
///       arguments: {}
/// ```
///
///
/// ### Create protection group for a type of resource
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.shield.ProtectionGroup("example", {
///     protectionGroupId: "example",
///     aggregation: "SUM",
///     pattern: "BY_RESOURCE_TYPE",
///     resourceType: "ELASTIC_IP_ALLOCATION",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.shield.ProtectionGroup("example",
///     protection_group_id="example",
///     aggregation="SUM",
///     pattern="BY_RESOURCE_TYPE",
///     resource_type="ELASTIC_IP_ALLOCATION")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Shield.ProtectionGroup("example", new()
///     {
///         ProtectionGroupId = "example",
///         Aggregation = "SUM",
///         Pattern = "BY_RESOURCE_TYPE",
///         ResourceType = "ELASTIC_IP_ALLOCATION",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/shield"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := shield.NewProtectionGroup(ctx, "example", &shield.ProtectionGroupArgs{
/// 			ProtectionGroupId: pulumi.String("example"),
/// 			Aggregation:       pulumi.String("SUM"),
/// 			Pattern:           pulumi.String("BY_RESOURCE_TYPE"),
/// 			ResourceType:      pulumi.String("ELASTIC_IP_ALLOCATION"),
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
/// resource "aws_shield_protection_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   protection_group_id = "example"
///   aggregation         = "SUM"
///   pattern             = "BY_RESOURCE_TYPE"
///   resource_type       = "ELASTIC_IP_ALLOCATION"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.shield.ProtectionGroup;
/// import com.pulumi.aws.shield.ProtectionGroupArgs;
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
///         var example = new ProtectionGroup("example", ProtectionGroupArgs.builder()
///             .protectionGroupId("example")
///             .aggregation("SUM")
///             .pattern("BY_RESOURCE_TYPE")
///             .resourceType("ELASTIC_IP_ALLOCATION")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:shield:ProtectionGroup
///     properties:
///       protectionGroupId: example
///       aggregation: SUM
///       pattern: BY_RESOURCE_TYPE
///       resourceType: ELASTIC_IP_ALLOCATION
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Shield protection group resources using their protection group ID. For example:
///
/// ```sh
/// $ pulumi import aws:shield/protectionGroup:ProtectionGroup example example
/// ```
class ProtectionGroup extends pulumi.CustomResource {
  /// Defines how AWS Shield combines resource data for the group in order to detect, mitigate, and report events.
  late final pulumi.Output<String> aggregation;

  /// ARNs of the resources to include in the protection group. You must set this when you set `pattern` to ARBITRARY and you must not set it for any other `pattern` setting.
  late final pulumi.Output<List<String>?> members;

  /// The criteria to use to choose the protected resources for inclusion in the group.
  late final pulumi.Output<String> pattern;

  /// ARN of the protection group.
  late final pulumi.Output<String> protectionGroupArn;

  /// The name of the protection group.
  late final pulumi.Output<String> protectionGroupId;

  /// The resource type to include in the protection group. You must set this when you set `pattern` to BY_RESOURCE_TYPE and you must not set it for any other `pattern` setting.
  late final pulumi.Output<String?> resourceType;

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [ProtectionGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProtectionGroup]. {@macro pulumi_shield_protection_group_protection_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProtectionGroup(
    String name, {
    ProtectionGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:shield/protectionGroup:ProtectionGroup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    aggregation = registerOutput<String>('aggregation');
    members = registerOutput<List<String>?>(
      'members',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    pattern = registerOutput<String>('pattern');
    protectionGroupArn = registerOutput<String>('protectionGroupArn');
    protectionGroupId = registerOutput<String>('protectionGroupId');
    resourceType = registerOutput<String?>('resourceType');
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

  /// Gets an existing [ProtectionGroup] resource's state with the given [name] and [id].
  static ProtectionGroup get(
    String name,
    pulumi.Input<String> id, {
    ProtectionGroupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProtectionGroup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProtectionGroup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:shield/protectionGroup:ProtectionGroup',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    aggregation = registerOutput<String>('aggregation');
    members = registerOutput<List<String>?>(
      'members',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    pattern = registerOutput<String>('pattern');
    protectionGroupArn = registerOutput<String>('protectionGroupArn');
    protectionGroupId = registerOutput<String>('protectionGroupId');
    resourceType = registerOutput<String?>('resourceType');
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

  /// Creates a typed reference to an existing [ProtectionGroup] resource.
  ProtectionGroup.reference(String urn)
    : super(
        'aws:shield/protectionGroup:ProtectionGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    aggregation = registerOutput<String>('aggregation');
    members = registerOutput<List<String>?>(
      'members',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    pattern = registerOutput<String>('pattern');
    protectionGroupArn = registerOutput<String>('protectionGroupArn');
    protectionGroupId = registerOutput<String>('protectionGroupId');
    resourceType = registerOutput<String?>('resourceType');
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
