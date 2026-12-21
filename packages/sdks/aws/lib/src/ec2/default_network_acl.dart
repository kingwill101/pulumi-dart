import 'package:pulumi/pulumi.dart' as pulumi;
import 'default_network_acl_args.dart';
import 'default_network_acl_egress.dart';
import 'default_network_acl_ingress.dart';
import 'default_network_acl_state.dart';

/// Provides a resource to manage a VPC's default network ACL. This resource can manage the default network ACL of the default or a non-default VPC.
///
/// &gt; **NOTE:** This is an advanced resource with special caveats. Please read this document in its entirety before using this resource. The `aws.ec2.DefaultNetworkAcl` behaves differently from normal resources. This provider does not _create_ this resource but instead attempts to "adopt" it into management.
///
/// Every VPC has a default network ACL that can be managed but not destroyed. When the provider first adopts the Default Network ACL, it **immediately removes all rules in the ACL**. It then proceeds to create any rules specified in the configuration. This step is required so that only the rules specified in the configuration are created.
///
/// This resource treats its inline rules as absolute; only the rules defined inline are created, and any additions/removals external to this resource will result in diffs being shown. For these reasons, this resource is incompatible with the `aws.ec2.NetworkAclRule` resource.
///
/// For more information about Network ACLs, see the AWS Documentation on [Network ACLs](http://docs.aws.amazon.com/AmazonVPC/latest/UserGuide/VPC_ACLs.html).
///
/// ## Example Usage
///
/// ### Basic Example
///
/// The following config gives the Default Network ACL the same rules that AWS includes but pulls the resource under management by this provider. This means that any ACL rules added or changed will be detected as drift.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const mainvpc = new aws.ec2.Vpc("mainvpc", {cidrBlock: "10.1.0.0/16"});
/// const _default = new aws.ec2.DefaultNetworkAcl("default", {
///     egress: [{
///         protocol: "-1",
///         ruleNo: 100,
///         action: "allow",
///         cidrBlock: "0.0.0.0/0",
///         fromPort: 0,
///         toPort: 0,
///     }],
///     ingress: [{
///         protocol: "-1",
///         ruleNo: 100,
///         action: "allow",
///         cidrBlock: "0.0.0.0/0",
///         fromPort: 0,
///         toPort: 0,
///     }],
///     defaultNetworkAclId: mainvpc.defaultNetworkAclId,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// mainvpc = aws.ec2.Vpc("mainvpc", cidr_block="10.1.0.0/16")
/// default = aws.ec2.DefaultNetworkAcl("default",
///     egress=[{
///         "protocol": "-1",
///         "rule_no": 100,
///         "action": "allow",
///         "cidr_block": "0.0.0.0/0",
///         "from_port": 0,
///         "to_port": 0,
///     }],
///     ingress=[{
///         "protocol": "-1",
///         "rule_no": 100,
///         "action": "allow",
///         "cidr_block": "0.0.0.0/0",
///         "from_port": 0,
///         "to_port": 0,
///     }],
///     default_network_acl_id=mainvpc.default_network_acl_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var mainvpc = new Aws.Ec2.Vpc("mainvpc", new()
///     {
///         CidrBlock = "10.1.0.0/16",
///     });
///
///     var @default = new Aws.Ec2.DefaultNetworkAcl("default", new()
///     {
///         Egress = new[]
///         {
///             new Aws.Ec2.Inputs.DefaultNetworkAclEgressArgs
///             {
///                 Protocol = "-1",
///                 RuleNo = 100,
///                 Action = "allow",
///                 CidrBlock = "0.0.0.0/0",
///                 FromPort = 0,
///                 ToPort = 0,
///             },
///         },
///         Ingress = new[]
///         {
///             new Aws.Ec2.Inputs.DefaultNetworkAclIngressArgs
///             {
///                 Protocol = "-1",
///                 RuleNo = 100,
///                 Action = "allow",
///                 CidrBlock = "0.0.0.0/0",
///                 FromPort = 0,
///                 ToPort = 0,
///             },
///         },
///         DefaultNetworkAclId = mainvpc.DefaultNetworkAclId,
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
/// 		mainvpc, err := ec2.NewVpc(ctx, "mainvpc", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("10.1.0.0/16"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewDefaultNetworkAcl(ctx, "default", &ec2.DefaultNetworkAclArgs{
/// 			Egress: ec2.DefaultNetworkAclEgressArray{
/// 				&ec2.DefaultNetworkAclEgressArgs{
/// 					Protocol:  pulumi.String("-1"),
/// 					RuleNo:    pulumi.Int(100),
/// 					Action:    pulumi.String("allow"),
/// 					CidrBlock: pulumi.String("0.0.0.0/0"),
/// 					FromPort:  pulumi.Int(0),
/// 					ToPort:    pulumi.Int(0),
/// 				},
/// 			},
/// 			Ingress: ec2.DefaultNetworkAclIngressArray{
/// 				&ec2.DefaultNetworkAclIngressArgs{
/// 					Protocol:  pulumi.String("-1"),
/// 					RuleNo:    pulumi.Int(100),
/// 					Action:    pulumi.String("allow"),
/// 					CidrBlock: pulumi.String("0.0.0.0/0"),
/// 					FromPort:  pulumi.Int(0),
/// 					ToPort:    pulumi.Int(0),
/// 				},
/// 			},
/// 			DefaultNetworkAclId: mainvpc.DefaultNetworkAclId,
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
/// resource "aws_ec2_vpc" "mainvpc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "10.1.0.0/16"
/// }
/// resource "aws_ec2_default_network_acl" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   egress {
///     protocol   = -1
///     rule_no    = 100
///     action     = "allow"
///     cidr_block = "0.0.0.0/0"
///     from_port  = 0
///     to_port    = 0
///   }
///   ingress {
///     protocol   = -1
///     rule_no    = 100
///     action     = "allow"
///     cidr_block = "0.0.0.0/0"
///     from_port  = 0
///     to_port    = 0
///   }
///   default_network_acl_id = aws_ec2_vpc.mainvpc.default_network_acl_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.DefaultNetworkAcl;
/// import com.pulumi.aws.ec2.DefaultNetworkAclArgs;
/// import com.pulumi.aws.ec2.inputs.DefaultNetworkAclEgressArgs;
/// import com.pulumi.aws.ec2.inputs.DefaultNetworkAclIngressArgs;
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
///         var mainvpc = new Vpc("mainvpc", VpcArgs.builder()
///             .cidrBlock("10.1.0.0/16")
///             .build());
///
///         var default_ = new DefaultNetworkAcl("default", DefaultNetworkAclArgs.builder()
///             .egress(DefaultNetworkAclEgressArgs.builder()
///                 .protocol("-1")
///                 .ruleNo(100)
///                 .action("allow")
///                 .cidrBlock("0.0.0.0/0")
///                 .fromPort(0)
///                 .toPort(0)
///                 .build())
///             .ingress(DefaultNetworkAclIngressArgs.builder()
///                 .protocol("-1")
///                 .ruleNo(100)
///                 .action("allow")
///                 .cidrBlock("0.0.0.0/0")
///                 .fromPort(0)
///                 .toPort(0)
///                 .build())
///             .defaultNetworkAclId(mainvpc.defaultNetworkAclId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   mainvpc:
///     type: aws:ec2:Vpc
///     properties:
///       cidrBlock: 10.1.0.0/16
///   default:
///     type: aws:ec2:DefaultNetworkAcl
///     properties:
///       egress:
///         - protocol: -1
///           ruleNo: 100
///           action: allow
///           cidrBlock: 0.0.0.0/0
///           fromPort: 0
///           toPort: 0
///       ingress:
///         - protocol: -1
///           ruleNo: 100
///           action: allow
///           cidrBlock: 0.0.0.0/0
///           fromPort: 0
///           toPort: 0
///       defaultNetworkAclId: ${mainvpc.defaultNetworkAclId}
/// ```
///
///
/// ### Example: Deny All Egress Traffic, Allow Ingress
///
/// The following denies all Egress traffic by omitting any `egress` rules, while including the default `ingress` rule to allow all traffic.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const mainvpc = new aws.ec2.Vpc("mainvpc", {cidrBlock: "10.1.0.0/16"});
/// const _default = new aws.ec2.DefaultNetworkAcl("default", {
///     ingress: [{
///         protocol: "-1",
///         ruleNo: 100,
///         action: "allow",
///         cidrBlock: mainvpcAwsDefaultVpc.cidrBlock,
///         fromPort: 0,
///         toPort: 0,
///     }],
///     defaultNetworkAclId: mainvpc.defaultNetworkAclId,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// mainvpc = aws.ec2.Vpc("mainvpc", cidr_block="10.1.0.0/16")
/// default = aws.ec2.DefaultNetworkAcl("default",
///     ingress=[{
///         "protocol": "-1",
///         "rule_no": 100,
///         "action": "allow",
///         "cidr_block": mainvpc_aws_default_vpc["cidrBlock"],
///         "from_port": 0,
///         "to_port": 0,
///     }],
///     default_network_acl_id=mainvpc.default_network_acl_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var mainvpc = new Aws.Ec2.Vpc("mainvpc", new()
///     {
///         CidrBlock = "10.1.0.0/16",
///     });
///
///     var @default = new Aws.Ec2.DefaultNetworkAcl("default", new()
///     {
///         Ingress = new[]
///         {
///             new Aws.Ec2.Inputs.DefaultNetworkAclIngressArgs
///             {
///                 Protocol = "-1",
///                 RuleNo = 100,
///                 Action = "allow",
///                 CidrBlock = mainvpcAwsDefaultVpc.CidrBlock,
///                 FromPort = 0,
///                 ToPort = 0,
///             },
///         },
///         DefaultNetworkAclId = mainvpc.DefaultNetworkAclId,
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
/// 		mainvpc, err := ec2.NewVpc(ctx, "mainvpc", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("10.1.0.0/16"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewDefaultNetworkAcl(ctx, "default", &ec2.DefaultNetworkAclArgs{
/// 			Ingress: ec2.DefaultNetworkAclIngressArray{
/// 				&ec2.DefaultNetworkAclIngressArgs{
/// 					Protocol:  pulumi.String("-1"),
/// 					RuleNo:    pulumi.Int(100),
/// 					Action:    pulumi.String("allow"),
/// 					CidrBlock: pulumi.Any(mainvpcAwsDefaultVpc.CidrBlock),
/// 					FromPort:  pulumi.Int(0),
/// 					ToPort:    pulumi.Int(0),
/// 				},
/// 			},
/// 			DefaultNetworkAclId: mainvpc.DefaultNetworkAclId,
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
/// resource "aws_ec2_vpc" "mainvpc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "10.1.0.0/16"
/// }
/// resource "aws_ec2_default_network_acl" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ingress {
///     protocol   = -1
///     rule_no    = 100
///     action     = "allow"
///     cidr_block = mainvpcAwsDefaultVpc.cidrBlock
///     from_port  = 0
///     to_port    = 0
///   }
///   default_network_acl_id = aws_ec2_vpc.mainvpc.default_network_acl_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.DefaultNetworkAcl;
/// import com.pulumi.aws.ec2.DefaultNetworkAclArgs;
/// import com.pulumi.aws.ec2.inputs.DefaultNetworkAclIngressArgs;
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
///         var mainvpc = new Vpc("mainvpc", VpcArgs.builder()
///             .cidrBlock("10.1.0.0/16")
///             .build());
///
///         var default_ = new DefaultNetworkAcl("default", DefaultNetworkAclArgs.builder()
///             .ingress(DefaultNetworkAclIngressArgs.builder()
///                 .protocol("-1")
///                 .ruleNo(100)
///                 .action("allow")
///                 .cidrBlock(mainvpcAwsDefaultVpc.get("cidrBlock"))
///                 .fromPort(0)
///                 .toPort(0)
///                 .build())
///             .defaultNetworkAclId(mainvpc.defaultNetworkAclId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   mainvpc:
///     type: aws:ec2:Vpc
///     properties:
///       cidrBlock: 10.1.0.0/16
///   default:
///     type: aws:ec2:DefaultNetworkAcl
///     properties:
///       ingress:
///         - protocol: -1
///           ruleNo: 100
///           action: allow
///           cidrBlock: ${mainvpcAwsDefaultVpc.cidrBlock}
///           fromPort: 0
///           toPort: 0
///       defaultNetworkAclId: ${mainvpc.defaultNetworkAclId}
/// ```
///
///
/// ### Example: Deny All Traffic To Any Subnet In The Default Network ACL
///
/// This config denies all traffic in the Default ACL. This can be useful if you want to lock down the VPC to force all resources to assign a non-default ACL.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const mainvpc = new aws.ec2.Vpc("mainvpc", {cidrBlock: "10.1.0.0/16"});
/// const _default = new aws.ec2.DefaultNetworkAcl("default", {defaultNetworkAclId: mainvpc.defaultNetworkAclId});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// mainvpc = aws.ec2.Vpc("mainvpc", cidr_block="10.1.0.0/16")
/// default = aws.ec2.DefaultNetworkAcl("default", default_network_acl_id=mainvpc.default_network_acl_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var mainvpc = new Aws.Ec2.Vpc("mainvpc", new()
///     {
///         CidrBlock = "10.1.0.0/16",
///     });
///
///     var @default = new Aws.Ec2.DefaultNetworkAcl("default", new()
///     {
///         DefaultNetworkAclId = mainvpc.DefaultNetworkAclId,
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
/// 		mainvpc, err := ec2.NewVpc(ctx, "mainvpc", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("10.1.0.0/16"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewDefaultNetworkAcl(ctx, "default", &ec2.DefaultNetworkAclArgs{
/// 			DefaultNetworkAclId: mainvpc.DefaultNetworkAclId,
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
/// resource "aws_ec2_vpc" "mainvpc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "10.1.0.0/16"
/// }
/// resource "aws_ec2_default_network_acl" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   default_network_acl_id = aws_ec2_vpc.mainvpc.default_network_acl_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.DefaultNetworkAcl;
/// import com.pulumi.aws.ec2.DefaultNetworkAclArgs;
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
///         var mainvpc = new Vpc("mainvpc", VpcArgs.builder()
///             .cidrBlock("10.1.0.0/16")
///             .build());
///
///         var default_ = new DefaultNetworkAcl("default", DefaultNetworkAclArgs.builder()
///             .defaultNetworkAclId(mainvpc.defaultNetworkAclId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   mainvpc:
///     type: aws:ec2:Vpc
///     properties:
///       cidrBlock: 10.1.0.0/16
///   default:
///     type: aws:ec2:DefaultNetworkAcl
///     properties:
///       defaultNetworkAclId: ${mainvpc.defaultNetworkAclId}
/// ```
///
///
/// ### Managing Subnets In A Default Network ACL
///
/// Within a VPC, all Subnets must be associated with a Network ACL. In order to "delete" the association between a Subnet and a non-default Network ACL, the association is destroyed by replacing it with an association between the Subnet and the Default ACL instead.
///
/// When managing the Default Network ACL, you cannot "remove" Subnets. Instead, they must be reassigned to another Network ACL, or the Subnet itself must be destroyed. Because of these requirements, removing the `subnetIds` attribute from the configuration of a `aws.ec2.DefaultNetworkAcl` resource may result in a reoccurring plan, until the Subnets are reassigned to another Network ACL or are destroyed.
///
/// Because Subnets are by default associated with the Default Network ACL, any non-explicit association will show up as a plan to remove the Subnet. For example: if you have a custom `aws.ec2.NetworkAcl` with two subnets attached, and you remove the `aws.ec2.NetworkAcl` resource, after successfully destroying this resource future plans will show a diff on the managed `aws.ec2.DefaultNetworkAcl`, as those two Subnets have been orphaned by the now destroyed network ACL and thus adopted by the Default Network ACL. In order to avoid a reoccurring plan, they will need to be reassigned, destroyed, or added to the `subnetIds` attribute of the `aws.ec2.DefaultNetworkAcl` entry.
///
/// As an alternative to the above, you can also specify the following lifecycle configuration in your `aws.ec2.DefaultNetworkAcl` resource:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const _default = new aws.ec2.DefaultNetworkAcl("default", {}, {
///     ignoreChanges: ["subnetIds"],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// default = aws.ec2.DefaultNetworkAcl("default", opts = pulumi.ResourceOptions(ignore_changes=["subnetIds"]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var @default = new Aws.Ec2.DefaultNetworkAcl("default", new()
///     {
///     }, new CustomResourceOptions
///     {
///         IgnoreChanges =
///         {
///             "subnetIds",
///         },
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
/// 		_, err := ec2.NewDefaultNetworkAcl(ctx, "default", nil, pulumi.IgnoreChanges([]string{
/// 			"subnetIds",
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
/// resource "aws_ec2_default_network_acl" "default" {
///   lifecycle {
///     ignore_changes        = [subnet_ids]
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
/// import com.pulumi.aws.ec2.DefaultNetworkAcl;
/// import com.pulumi.aws.ec2.DefaultNetworkAclArgs;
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
///         var default_ = new DefaultNetworkAcl("default", DefaultNetworkAclArgs.Empty, CustomResourceOptions.builder()
///             .ignoreChanges("subnetIds")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   default:
///     type: aws:ec2:DefaultNetworkAcl
///     options:
///       ignoreChanges:
///         - subnetIds
/// ```
///
///
/// ### Removing `aws.ec2.DefaultNetworkAcl` From Your Configuration
///
/// Each AWS VPC comes with a Default Network ACL that cannot be deleted. The `aws.ec2.DefaultNetworkAcl` allows you to manage this Network ACL, but the provider cannot destroy it. Removing this resource from your configuration will remove it from your statefile and management, **but will not destroy the Network ACL.** All Subnets associations and ingress or egress rules will be left as they are at the time of removal. You can resume managing them via the AWS Console.
///
/// ## Import
///
/// Using `pulumi import`, import Default Network ACLs using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/defaultNetworkAcl:DefaultNetworkAcl sample acl-7aaabd18
/// ```
class DefaultNetworkAcl extends pulumi.CustomResource {
  /// ARN of the Default Network ACL
  late final pulumi.Output<String> arn;
  /// Network ACL ID to manage. This attribute is exported from `aws.ec2.Vpc`, or manually found via the AWS Console.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> defaultNetworkAclId;
  /// Configuration block for an egress rule. Detailed below.
  late final pulumi.Output<List<DefaultNetworkAclEgress>?> egress;
  /// Configuration block for an ingress rule. Detailed below.
  late final pulumi.Output<List<DefaultNetworkAclIngress>?> ingress;
  /// ID of the AWS account that owns the Default Network ACL
  late final pulumi.Output<String> ownerId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// List of Subnet IDs to apply the ACL to. See the notes above on Managing Subnets in the Default Network ACL
  late final pulumi.Output<List<String>?> subnetIds;
  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// ID of the associated VPC
  late final pulumi.Output<String> vpcId;

  /// Creates a new [DefaultNetworkAcl].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DefaultNetworkAcl]. {@macro pulumi_ec2_default_network_acl_default_network_acl_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DefaultNetworkAcl(
    String name, {
    DefaultNetworkAclArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/defaultNetworkAcl:DefaultNetworkAcl',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    defaultNetworkAclId = registerOutput<String>('defaultNetworkAclId');
    egress = registerOutput<List<DefaultNetworkAclEgress>?>('egress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclEgress>(guardedValue, (value) => DefaultNetworkAclEgress.fromMap((value as Map).cast<String, dynamic>())); });
    ingress = registerOutput<List<DefaultNetworkAclIngress>?>('ingress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclIngress>(guardedValue, (value) => DefaultNetworkAclIngress.fromMap((value as Map).cast<String, dynamic>())); });
    ownerId = registerOutput<String>('ownerId');
    region = registerOutput<String>('region');
    subnetIds = registerOutput<List<String>?>('subnetIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcId = registerOutput<String>('vpcId');
  }

  /// Gets an existing [DefaultNetworkAcl] resource's state with the given [name] and [id].
  static DefaultNetworkAcl get(
    String name,
    pulumi.Input<String> id, {
    DefaultNetworkAclState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DefaultNetworkAcl._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DefaultNetworkAcl._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/defaultNetworkAcl:DefaultNetworkAcl',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    defaultNetworkAclId = registerOutput<String>('defaultNetworkAclId');
    egress = registerOutput<List<DefaultNetworkAclEgress>?>('egress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclEgress>(guardedValue, (value) => DefaultNetworkAclEgress.fromMap((value as Map).cast<String, dynamic>())); });
    ingress = registerOutput<List<DefaultNetworkAclIngress>?>('ingress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclIngress>(guardedValue, (value) => DefaultNetworkAclIngress.fromMap((value as Map).cast<String, dynamic>())); });
    ownerId = registerOutput<String>('ownerId');
    region = registerOutput<String>('region');
    subnetIds = registerOutput<List<String>?>('subnetIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcId = registerOutput<String>('vpcId');
  }

  /// Creates a typed reference to an existing [DefaultNetworkAcl] resource.
  DefaultNetworkAcl.reference(String urn)
    : super(
        'aws:ec2/defaultNetworkAcl:DefaultNetworkAcl',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    defaultNetworkAclId = registerOutput<String>('defaultNetworkAclId');
    egress = registerOutput<List<DefaultNetworkAclEgress>?>('egress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclEgress>(guardedValue, (value) => DefaultNetworkAclEgress.fromMap((value as Map).cast<String, dynamic>())); });
    ingress = registerOutput<List<DefaultNetworkAclIngress>?>('ingress', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<DefaultNetworkAclIngress>(guardedValue, (value) => DefaultNetworkAclIngress.fromMap((value as Map).cast<String, dynamic>())); });
    ownerId = registerOutput<String>('ownerId');
    region = registerOutput<String>('region');
    subnetIds = registerOutput<List<String>?>('subnetIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcId = registerOutput<String>('vpcId');
  }
}
