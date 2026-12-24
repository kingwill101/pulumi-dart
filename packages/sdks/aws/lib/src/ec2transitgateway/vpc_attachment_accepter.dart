import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_attachment_accepter_args.dart';
import 'vpc_attachment_accepter_state.dart';

/// Manages the accepter's side of an EC2 Transit Gateway VPC Attachment.
///
/// When a cross-account (requester's AWS account differs from the accepter's AWS account) EC2 Transit Gateway VPC Attachment
/// is created, an EC2 Transit Gateway VPC Attachment resource is automatically created in the accepter's account.
/// The requester can use the `aws.ec2transitgateway.VpcAttachment` resource to manage its side of the connection
/// and the accepter can use the `aws.ec2transitgateway.VpcAttachmentAccepter` resource to "adopt" its side of the
/// connection into management.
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
/// const example = new aws.ec2transitgateway.VpcAttachmentAccepter("example", {
///     transitGatewayAttachmentId: exampleAwsEc2TransitGatewayVpcAttachment.id,
///     tags: {
///         Name: "Example cross-account attachment",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2transitgateway.VpcAttachmentAccepter("example",
///     transit_gateway_attachment_id=example_aws_ec2_transit_gateway_vpc_attachment["id"],
///     tags={
///         "Name": "Example cross-account attachment",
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
///     var example = new Aws.Ec2TransitGateway.VpcAttachmentAccepter("example", new()
///     {
///         TransitGatewayAttachmentId = exampleAwsEc2TransitGatewayVpcAttachment.Id,
///         Tags =
///         {
///             { "Name", "Example cross-account attachment" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2transitgateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ec2transitgateway.NewVpcAttachmentAccepter(ctx, "example", &ec2transitgateway.VpcAttachmentAccepterArgs{
/// 			TransitGatewayAttachmentId: pulumi.Any(exampleAwsEc2TransitGatewayVpcAttachment.Id),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Example cross-account attachment"),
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
/// resource "aws_ec2transitgateway_vpc_attachment_accepter" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   transit_gateway_attachment_id = exampleAwsEc2TransitGatewayVpcAttachment.id
///   tags = {
///     "Name" = "Example cross-account attachment"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentAccepter;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentAccepterArgs;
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
///         var example = new VpcAttachmentAccepter("example", VpcAttachmentAccepterArgs.builder()
///             .transitGatewayAttachmentId(exampleAwsEc2TransitGatewayVpcAttachment.get("id"))
///             .tags(Map.of("Name", "Example cross-account attachment"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2transitgateway:VpcAttachmentAccepter
///     properties:
///       transitGatewayAttachmentId: ${exampleAwsEc2TransitGatewayVpcAttachment.id}
///       tags:
///         Name: Example cross-account attachment
/// ```
///
///
/// ### Cross-Account Usage
///
/// This example creates a Transit Gateway in one AWS account (the accepter), shares it with a second AWS account (the VPC owner) using Resource Access Manager (RAM), attaches a VPC in the second account to the Transit Gateway, and accepts the attachment in the first account.
///
/// &gt; **Note:** This example requires both AWS accounts to be in the same AWS Organization with [RAM sharing with AWS Organizations enabled](https://docs.aws.amazon.com/ram/latest/userguide/getting-started-sharing.html#getting-started-sharing-orgs). For accounts outside the Organization, set `allowExternalPrincipals = true` on the `aws.ram.ResourceShare`, accept the RAM invitation in the VPC owner's account with the `aws.ram.ResourceShareAccepter` resource, and add the accepter to the attachment's `dependsOn`.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const vpcOwner = aws.getCallerIdentity({});
/// const available = aws.getAvailabilityZones({
///     state: "available",
/// });
/// // Accepter's side: create and share the Transit Gateway.
/// const example = new aws.ec2transitgateway.TransitGateway("example", {tags: {
///     Name: "example",
/// }});
/// const exampleResourceShare = new aws.ram.ResourceShare("example", {name: "example"});
/// const exampleResourceAssociation = new aws.ram.ResourceAssociation("example", {
///     resourceArn: example.arn,
///     resourceShareArn: exampleResourceShare.arn,
/// });
/// const examplePrincipalAssociation = new aws.ram.PrincipalAssociation("example", {
///     principal: vpcOwner.then(vpcOwner => vpcOwner.accountId),
///     resourceShareArn: exampleResourceShare.arn,
/// });
/// // VPC owner's side: create the VPC and the attachment.
/// const exampleVpc = new aws.ec2.Vpc("example", {cidrBlock: "10.0.0.0/16"});
/// const exampleSubnet = new aws.ec2.Subnet("example", {
///     availabilityZone: available.then(available => available.names?.[0]),
///     cidrBlock: "10.0.0.0/24",
///     vpcId: exampleVpc.id,
/// });
/// const exampleVpcAttachment = new aws.ec2transitgateway.VpcAttachment("example", {
///     subnetIds: [exampleSubnet.id],
///     transitGatewayId: example.id,
///     vpcId: exampleVpc.id,
///     tags: {
///         Name: "example",
///         Side: "Creator",
///     },
/// }, {
///     dependsOn: [
///         examplePrincipalAssociation,
///         exampleResourceAssociation,
///     ],
/// });
/// // Accepter's side: accept the attachment.
/// const exampleVpcAttachmentAccepter = new aws.ec2transitgateway.VpcAttachmentAccepter("example", {
///     transitGatewayAttachmentId: exampleVpcAttachment.id,
///     tags: {
///         Name: "example",
///         Side: "Accepter",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// vpc_owner = aws.get_caller_identity()
/// available = aws.get_availability_zones(state="available")
/// # Accepter's side: create and share the Transit Gateway.
/// example = aws.ec2transitgateway.TransitGateway("example", tags={
///     "Name": "example",
/// })
/// example_resource_share = aws.ram.ResourceShare("example", name="example")
/// example_resource_association = aws.ram.ResourceAssociation("example",
///     resource_arn=example.arn,
///     resource_share_arn=example_resource_share.arn)
/// example_principal_association = aws.ram.PrincipalAssociation("example",
///     principal=vpc_owner.account_id,
///     resource_share_arn=example_resource_share.arn)
/// # VPC owner's side: create the VPC and the attachment.
/// example_vpc = aws.ec2.Vpc("example", cidr_block="10.0.0.0/16")
/// example_subnet = aws.ec2.Subnet("example",
///     availability_zone=available.names[0],
///     cidr_block="10.0.0.0/24",
///     vpc_id=example_vpc.id)
/// example_vpc_attachment = aws.ec2transitgateway.VpcAttachment("example",
///     subnet_ids=[example_subnet.id],
///     transit_gateway_id=example.id,
///     vpc_id=example_vpc.id,
///     tags={
///         "Name": "example",
///         "Side": "Creator",
///     },
///     opts = pulumi.ResourceOptions(depends_on=[
///             example_principal_association,
///             example_resource_association,
///         ]))
/// # Accepter's side: accept the attachment.
/// example_vpc_attachment_accepter = aws.ec2transitgateway.VpcAttachmentAccepter("example",
///     transit_gateway_attachment_id=example_vpc_attachment.id,
///     tags={
///         "Name": "example",
///         "Side": "Accepter",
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
///     var vpcOwner = Aws.GetCallerIdentity.Invoke();
///
///     var available = Aws.GetAvailabilityZones.Invoke(new()
///     {
///         State = "available",
///     });
///
///     // Accepter's side: create and share the Transit Gateway.
///     var example = new Aws.Ec2TransitGateway.TransitGateway("example", new()
///     {
///         Tags =
///         {
///             { "Name", "example" },
///         },
///     });
///
///     var exampleResourceShare = new Aws.Ram.ResourceShare("example", new()
///     {
///         Name = "example",
///     });
///
///     var exampleResourceAssociation = new Aws.Ram.ResourceAssociation("example", new()
///     {
///         ResourceArn = example.Arn,
///         ResourceShareArn = exampleResourceShare.Arn,
///     });
///
///     var examplePrincipalAssociation = new Aws.Ram.PrincipalAssociation("example", new()
///     {
///         Principal = vpcOwner.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId),
///         ResourceShareArn = exampleResourceShare.Arn,
///     });
///
///     // VPC owner's side: create the VPC and the attachment.
///     var exampleVpc = new Aws.Ec2.Vpc("example", new()
///     {
///         CidrBlock = "10.0.0.0/16",
///     });
///
///     var exampleSubnet = new Aws.Ec2.Subnet("example", new()
///     {
///         AvailabilityZone = available.Apply(getAvailabilityZonesResult => getAvailabilityZonesResult.Names[0]),
///         CidrBlock = "10.0.0.0/24",
///         VpcId = exampleVpc.Id,
///     });
///
///     var exampleVpcAttachment = new Aws.Ec2TransitGateway.VpcAttachment("example", new()
///     {
///         SubnetIds = new[]
///         {
///             exampleSubnet.Id,
///         },
///         TransitGatewayId = example.Id,
///         VpcId = exampleVpc.Id,
///         Tags =
///         {
///             { "Name", "example" },
///             { "Side", "Creator" },
///         },
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             examplePrincipalAssociation,
///             exampleResourceAssociation,
///         },
///     });
///
///     // Accepter's side: accept the attachment.
///     var exampleVpcAttachmentAccepter = new Aws.Ec2TransitGateway.VpcAttachmentAccepter("example", new()
///     {
///         TransitGatewayAttachmentId = exampleVpcAttachment.Id,
///         Tags =
///         {
///             { "Name", "example" },
///             { "Side", "Accepter" },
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
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2transitgateway"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ram"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		vpcOwner, err := aws.GetCallerIdentity(ctx, &aws.GetCallerIdentityArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		available, err := aws.GetAvailabilityZones(ctx, &aws.GetAvailabilityZonesArgs{
/// 			State: pulumi.StringRef("available"),
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Accepter's side: create and share the Transit Gateway.
/// 		example, err := ec2transitgateway.NewTransitGateway(ctx, "example", &ec2transitgateway.TransitGatewayArgs{
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("example"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleResourceShare, err := ram.NewResourceShare(ctx, "example", &ram.ResourceShareArgs{
/// 			Name: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleResourceAssociation, err := ram.NewResourceAssociation(ctx, "example", &ram.ResourceAssociationArgs{
/// 			ResourceArn:      example.Arn,
/// 			ResourceShareArn: exampleResourceShare.Arn,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		examplePrincipalAssociation, err := ram.NewPrincipalAssociation(ctx, "example", &ram.PrincipalAssociationArgs{
/// 			Principal:        pulumi.String(vpcOwner.AccountId),
/// 			ResourceShareArn: exampleResourceShare.Arn,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// VPC owner's side: create the VPC and the attachment.
/// 		exampleVpc, err := ec2.NewVpc(ctx, "example", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("10.0.0.0/16"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleSubnet, err := ec2.NewSubnet(ctx, "example", &ec2.SubnetArgs{
/// 			AvailabilityZone: pulumi.String(available.Names[0]),
/// 			CidrBlock:        pulumi.String("10.0.0.0/24"),
/// 			VpcId:            exampleVpc.ID(),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleVpcAttachment, err := ec2transitgateway.NewVpcAttachment(ctx, "example", &ec2transitgateway.VpcAttachmentArgs{
/// 			SubnetIds: pulumi.StringArray{
/// 				exampleSubnet.ID(),
/// 			},
/// 			TransitGatewayId: example.ID(),
/// 			VpcId:            exampleVpc.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("example"),
/// 				"Side": pulumi.String("Creator"),
/// 			},
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			examplePrincipalAssociation,
/// 			exampleResourceAssociation,
/// 		}))
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Accepter's side: accept the attachment.
/// 		_, err = ec2transitgateway.NewVpcAttachmentAccepter(ctx, "example", &ec2transitgateway.VpcAttachmentAccepterArgs{
/// 			TransitGatewayAttachmentId: exampleVpcAttachment.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("example"),
/// 				"Side": pulumi.String("Accepter"),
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
/// data "aws_caller_identity" "vpcOwner" {
/// }
/// data "aws_availability_zones" "available" {
///   state = "available"
/// }
///
/// # Accepter's side: create and share the Transit Gateway.
/// resource "aws_ec2transitgateway_transit_gateway" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "Name" = "example"
///   }
/// }
/// resource "aws_ram_resource_share" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "example"
/// }
/// resource "aws_ram_resource_association" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   resource_arn       = aws_ec2transitgateway_transit_gateway.example.arn
///   resource_share_arn = aws_ram_resource_share.example.arn
/// }
/// resource "aws_ram_principal_association" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   principal          = data.aws_caller_identity.vpcOwner.account_id
///   resource_share_arn = aws_ram_resource_share.example.arn
/// }
/// # VPC owner's side: create the VPC and the attachment.
/// resource "aws_ec2_vpc" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "10.0.0.0/16"
/// }
/// resource "aws_ec2_subnet" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   availability_zone = data.aws_availability_zones.available.names[0]
///   cidr_block        = "10.0.0.0/24"
///   vpc_id            = aws_ec2_vpc.example.id
/// }
/// resource "aws_ec2transitgateway_vpc_attachment" "example" {
///   depends_on = [aws_ram_principal_association.example, aws_ram_resource_association.example]
///   lifecycle {
///     create_before_destroy = true
///   }
///   subnet_ids         = [aws_ec2_subnet.example.id]
///   transit_gateway_id = aws_ec2transitgateway_transit_gateway.example.id
///   vpc_id             = aws_ec2_vpc.example.id
///   tags = {
///     "Name" = "example"
///     "Side" = "Creator"
///   }
/// }
/// # Accepter's side: accept the attachment.
/// resource "aws_ec2transitgateway_vpc_attachment_accepter" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   transit_gateway_attachment_id = aws_ec2transitgateway_vpc_attachment.example.id
///   tags = {
///     "Name" = "example"
///     "Side" = "Accepter"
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
/// import com.pulumi.aws.inputs.GetCallerIdentityArgs;
/// import com.pulumi.aws.inputs.GetAvailabilityZonesArgs;
/// import com.pulumi.aws.ec2transitgateway.TransitGateway;
/// import com.pulumi.aws.ec2transitgateway.TransitGatewayArgs;
/// import com.pulumi.aws.ram.ResourceShare;
/// import com.pulumi.aws.ram.ResourceShareArgs;
/// import com.pulumi.aws.ram.ResourceAssociation;
/// import com.pulumi.aws.ram.ResourceAssociationArgs;
/// import com.pulumi.aws.ram.PrincipalAssociation;
/// import com.pulumi.aws.ram.PrincipalAssociationArgs;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.Subnet;
/// import com.pulumi.aws.ec2.SubnetArgs;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachment;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentArgs;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentAccepter;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentAccepterArgs;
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
///         final var vpcOwner = AwsFunctions.getCallerIdentity(GetCallerIdentityArgs.builder()
///             .build());
///
///         final var available = AwsFunctions.getAvailabilityZones(GetAvailabilityZonesArgs.builder()
///             .state("available")
///             .build());
///
///         // Accepter's side: create and share the Transit Gateway.
///         var example = new TransitGateway("example", TransitGatewayArgs.builder()
///             .tags(Map.of("Name", "example"))
///             .build());
///
///         var exampleResourceShare = new ResourceShare("exampleResourceShare", ResourceShareArgs.builder()
///             .name("example")
///             .build());
///
///         var exampleResourceAssociation = new ResourceAssociation("exampleResourceAssociation", ResourceAssociationArgs.builder()
///             .resourceArn(example.arn())
///             .resourceShareArn(exampleResourceShare.arn())
///             .build());
///
///         var examplePrincipalAssociation = new PrincipalAssociation("examplePrincipalAssociation", PrincipalAssociationArgs.builder()
///             .principal(vpcOwner.accountId())
///             .resourceShareArn(exampleResourceShare.arn())
///             .build());
///
///         // VPC owner's side: create the VPC and the attachment.
///         var exampleVpc = new Vpc("exampleVpc", VpcArgs.builder()
///             .cidrBlock("10.0.0.0/16")
///             .build());
///
///         var exampleSubnet = new Subnet("exampleSubnet", SubnetArgs.builder()
///             .availabilityZone(available.names()[0])
///             .cidrBlock("10.0.0.0/24")
///             .vpcId(exampleVpc.id())
///             .build());
///
///         var exampleVpcAttachment = new VpcAttachment("exampleVpcAttachment", VpcAttachmentArgs.builder()
///             .subnetIds(exampleSubnet.id())
///             .transitGatewayId(example.id())
///             .vpcId(exampleVpc.id())
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "example"),
///                 Map.entry("Side", "Creator")
///             ))
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(
///                     examplePrincipalAssociation,
///                     exampleResourceAssociation)
///                 .build());
///
///         // Accepter's side: accept the attachment.
///         var exampleVpcAttachmentAccepter = new VpcAttachmentAccepter("exampleVpcAttachmentAccepter", VpcAttachmentAccepterArgs.builder()
///             .transitGatewayAttachmentId(exampleVpcAttachment.id())
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "example"),
///                 Map.entry("Side", "Accepter")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   # Accepter's side: create and share the Transit Gateway.
///   example:
///     type: aws:ec2transitgateway:TransitGateway
///     properties:
///       tags:
///         Name: example
///   exampleResourceShare:
///     type: aws:ram:ResourceShare
///     name: example
///     properties:
///       name: example
///   exampleResourceAssociation:
///     type: aws:ram:ResourceAssociation
///     name: example
///     properties:
///       resourceArn: ${example.arn}
///       resourceShareArn: ${exampleResourceShare.arn}
///   examplePrincipalAssociation:
///     type: aws:ram:PrincipalAssociation
///     name: example
///     properties:
///       principal: ${vpcOwner.accountId}
///       resourceShareArn: ${exampleResourceShare.arn}
///   # VPC owner's side: create the VPC and the attachment.
///   exampleVpc:
///     type: aws:ec2:Vpc
///     name: example
///     properties:
///       cidrBlock: 10.0.0.0/16
///   exampleSubnet:
///     type: aws:ec2:Subnet
///     name: example
///     properties:
///       availabilityZone: ${available.names[0]}
///       cidrBlock: 10.0.0.0/24
///       vpcId: ${exampleVpc.id}
///   exampleVpcAttachment:
///     type: aws:ec2transitgateway:VpcAttachment
///     name: example
///     properties:
///       subnetIds:
///         - ${exampleSubnet.id}
///       transitGatewayId: ${example.id}
///       vpcId: ${exampleVpc.id}
///       tags:
///         Name: example
///         Side: Creator
///     options:
///       dependsOn:
///         - ${examplePrincipalAssociation}
///         - ${exampleResourceAssociation}
///   # Accepter's side: accept the attachment.
///   exampleVpcAttachmentAccepter:
///     type: aws:ec2transitgateway:VpcAttachmentAccepter
///     name: example
///     properties:
///       transitGatewayAttachmentId: ${exampleVpcAttachment.id}
///       tags:
///         Name: example
///         Side: Accepter
/// variables:
///   vpcOwner:
///     fn::invoke:
///       function: aws:getCallerIdentity
///       arguments: {}
///   available:
///     fn::invoke:
///       function: aws:getAvailabilityZones
///       arguments:
///         state: available
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.ec2transitgateway.VpcAttachmentAccepter` using the EC2 Transit Gateway Attachment identifier. For example:
///
/// ```sh
/// $ pulumi import aws:ec2transitgateway/vpcAttachmentAccepter:VpcAttachmentAccepter example tgw-attach-12345678
/// ```
class VpcAttachmentAccepter extends pulumi.CustomResource {
  /// Whether Appliance Mode support is enabled. Valid values: `disable`, `enable`.
  late final pulumi.Output<String> applianceModeSupport;

  /// Whether DNS support is enabled. Valid values: `disable`, `enable`.
  late final pulumi.Output<String> dnsSupport;

  /// Whether IPv6 support is enabled. Valid values: `disable`, `enable`.
  late final pulumi.Output<String> ipv6Support;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Whether Security Group Referencing Support is enabled. Valid values: `disable`, `enable`.
  late final pulumi.Output<String> securityGroupReferencingSupport;

  /// Identifiers of EC2 Subnets.
  late final pulumi.Output<List<String>> subnetIds;

  /// Key-value tags for the EC2 Transit Gateway VPC Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// The ID of the EC2 Transit Gateway Attachment to manage.
  late final pulumi.Output<String> transitGatewayAttachmentId;

  /// Boolean whether the VPC Attachment should be associated with the EC2 Transit Gateway association default route table. Default value: `true`.
  late final pulumi.Output<bool?> transitGatewayDefaultRouteTableAssociation;

  /// Boolean whether the VPC Attachment should propagate routes with the EC2 Transit Gateway propagation default route table. Default value: `true`.
  late final pulumi.Output<bool?> transitGatewayDefaultRouteTablePropagation;

  /// Identifier of EC2 Transit Gateway.
  late final pulumi.Output<String> transitGatewayId;

  /// Identifier of EC2 VPC.
  late final pulumi.Output<String> vpcId;

  /// Identifier of the AWS account that owns the EC2 VPC.
  late final pulumi.Output<String> vpcOwnerId;

  /// Creates a new [VpcAttachmentAccepter].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VpcAttachmentAccepter]. {@macro pulumi_ec2transitgateway_vpc_attachment_accepter_vpc_attachment_accepter_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VpcAttachmentAccepter(
    String name, {
    VpcAttachmentAccepterArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/vpcAttachmentAccepter:VpcAttachmentAccepter',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    applianceModeSupport = registerOutput<String>('applianceModeSupport');
    dnsSupport = registerOutput<String>('dnsSupport');
    ipv6Support = registerOutput<String>('ipv6Support');
    region = registerOutput<String>('region');
    securityGroupReferencingSupport = registerOutput<String>(
      'securityGroupReferencingSupport',
    );
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    vpcId = registerOutput<String>('vpcId');
    vpcOwnerId = registerOutput<String>('vpcOwnerId');
  }

  /// Gets an existing [VpcAttachmentAccepter] resource's state with the given [name] and [id].
  static VpcAttachmentAccepter get(
    String name,
    pulumi.Input<String> id, {
    VpcAttachmentAccepterState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VpcAttachmentAccepter._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VpcAttachmentAccepter._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/vpcAttachmentAccepter:VpcAttachmentAccepter',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applianceModeSupport = registerOutput<String>('applianceModeSupport');
    dnsSupport = registerOutput<String>('dnsSupport');
    ipv6Support = registerOutput<String>('ipv6Support');
    region = registerOutput<String>('region');
    securityGroupReferencingSupport = registerOutput<String>(
      'securityGroupReferencingSupport',
    );
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    vpcId = registerOutput<String>('vpcId');
    vpcOwnerId = registerOutput<String>('vpcOwnerId');
  }

  /// Creates a typed reference to an existing [VpcAttachmentAccepter] resource.
  VpcAttachmentAccepter.reference(String urn)
    : super(
        'aws:ec2transitgateway/vpcAttachmentAccepter:VpcAttachmentAccepter',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applianceModeSupport = registerOutput<String>('applianceModeSupport');
    dnsSupport = registerOutput<String>('dnsSupport');
    ipv6Support = registerOutput<String>('ipv6Support');
    region = registerOutput<String>('region');
    securityGroupReferencingSupport = registerOutput<String>(
      'securityGroupReferencingSupport',
    );
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    vpcId = registerOutput<String>('vpcId');
    vpcOwnerId = registerOutput<String>('vpcOwnerId');
  }
}
