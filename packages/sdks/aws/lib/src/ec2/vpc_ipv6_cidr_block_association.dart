import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipv6_cidr_block_association_args.dart';
import 'vpc_ipv6_cidr_block_association_state.dart';

/// Provides a resource to associate additional IPv6 CIDR blocks with a VPC.
///
/// The `aws.ec2.VpcIpv6CidrBlockAssociation` resource allows IPv6 CIDR blocks to be added to the VPC.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.ec2.Vpc("test", {cidrBlock: "10.0.0.0/16"});
/// const testVpcIpv6CidrBlockAssociation = new aws.ec2.VpcIpv6CidrBlockAssociation("test", {
///     ipv6IpamPoolId: testAwsVpcIpamPool.id,
///     vpcId: test.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.ec2.Vpc("test", cidr_block="10.0.0.0/16")
/// test_vpc_ipv6_cidr_block_association = aws.ec2.VpcIpv6CidrBlockAssociation("test",
///     ipv6_ipam_pool_id=test_aws_vpc_ipam_pool["id"],
///     vpc_id=test.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.Ec2.Vpc("test", new()
///     {
///         CidrBlock = "10.0.0.0/16",
///     });
///
///     var testVpcIpv6CidrBlockAssociation = new Aws.Ec2.VpcIpv6CidrBlockAssociation("test", new()
///     {
///         Ipv6IpamPoolId = testAwsVpcIpamPool.Id,
///         VpcId = test.Id,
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
/// 		test, err := ec2.NewVpc(ctx, "test", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("10.0.0.0/16"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewVpcIpv6CidrBlockAssociation(ctx, "test", &ec2.VpcIpv6CidrBlockAssociationArgs{
/// 			Ipv6IpamPoolId: pulumi.Any(testAwsVpcIpamPool.Id),
/// 			VpcId:          test.ID(),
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
/// resource "aws_ec2_vpc" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "10.0.0.0/16"
/// }
/// resource "aws_ec2_vpc_ipv6_cidr_block_association" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ipv6_ipam_pool_id = testAwsVpcIpamPool.id
///   vpc_id            = aws_ec2_vpc.test.id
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
/// import com.pulumi.aws.ec2.VpcIpv6CidrBlockAssociation;
/// import com.pulumi.aws.ec2.VpcIpv6CidrBlockAssociationArgs;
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
///         var test = new Vpc("test", VpcArgs.builder()
///             .cidrBlock("10.0.0.0/16")
///             .build());
///
///         var testVpcIpv6CidrBlockAssociation = new VpcIpv6CidrBlockAssociation("testVpcIpv6CidrBlockAssociation", VpcIpv6CidrBlockAssociationArgs.builder()
///             .ipv6IpamPoolId(testAwsVpcIpamPool.get("id"))
///             .vpcId(test.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:ec2:Vpc
///     properties:
///       cidrBlock: 10.0.0.0/16
///   testVpcIpv6CidrBlockAssociation:
///     type: aws:ec2:VpcIpv6CidrBlockAssociation
///     name: test
///     properties:
///       ipv6IpamPoolId: ${testAwsVpcIpamPool.id}
///       vpcId: ${test.id}
/// ```
///
///
/// ## Import
///
/// or
///
///
/// or
///
///
/// Using `pulumi import`, import `aws.ec2.VpcIpv6CidrBlockAssociation` using the VPC CIDR association ID and optionally the IPv6 IPAM pool ID and netmask length. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation example vpc-cidr-assoc-0754129087e149dcd
/// ```
///
/// or
///
/// ```sh
/// $ pulumi import aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation example vpc-cidr-assoc-0754129087e149dcd,ipam-pool-0611d1d6bbc05ce60
/// ```
///
/// or
///
/// ```sh
/// $ pulumi import aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation example vpc-cidr-assoc-0754129087e149dcd,ipam-pool-0611d1d6bbc05ce60,56
/// ```
class VpcIpv6CidrBlockAssociation extends pulumi.CustomResource {
  /// Whether to request an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IPv6 addresses, or the size of the CIDR block. Default is `false`. Conflicts with `ipv6IpamPoolId`, `ipv6Pool`, `ipv6CidrBlock` and `ipv6NetmaskLength`.
  late final pulumi.Output<bool> assignGeneratedIpv6CidrBlock;

  /// Source that allocated the IP address space. Values: `amazon`, `byoip`, `none`.
  late final pulumi.Output<String> ipSource;

  /// Public IPv6 addresses are those advertised on the internet from AWS. Private IP addresses are not and cannot be advertised on the internet from AWS. Values: `public`, `private`.
  late final pulumi.Output<String> ipv6AddressAttribute;

  /// IPv6 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv6NetmaskLength`. This parameter is required if `ipv6NetmaskLength` is not set and the IPAM pool does not have `allocationDefaultNetmask` set. Conflicts with `assignGeneratedIpv6CidrBlock`.
  late final pulumi.Output<String> ipv6CidrBlock;

  /// ID of an IPv6 IPAM pool you want to use for allocating this VPC's CIDR. IPAM is a VPC feature that you can use to automate your IP address management workflows including assigning, tracking, troubleshooting, and auditing IP addresses across AWS Regions and accounts. Conflict with `assignGeneratedIpv6CidrBlock` and `ipv6Pool`.
  late final pulumi.Output<String?> ipv6IpamPoolId;

  /// Netmask length of the IPv6 CIDR you want to allocate to this VPC. Requires specifying a `ipv6IpamPoolId`. This parameter is optional if the IPAM pool has `allocationDefaultNetmask` set, otherwise it or `ipv6CidrBlock` are required. Conflicts with `ipv6CidrBlock`.
  late final pulumi.Output<int?> ipv6NetmaskLength;

  /// ID of an IPv6 address pool from which to allocate the IPv6 CIDR block. Conflicts with `assignGeneratedIpv6CidrBlock` and `ipv6IpamPoolId`.
  late final pulumi.Output<String> ipv6Pool;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ID of the VPC to make the association with.
  late final pulumi.Output<String> vpcId;

  /// Creates a new [VpcIpv6CidrBlockAssociation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VpcIpv6CidrBlockAssociation]. {@macro pulumi_ec2_vpc_ipv6_cidr_block_association_vpc_ipv6_cidr_block_association_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VpcIpv6CidrBlockAssociation(
    String name, {
    VpcIpv6CidrBlockAssociationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    assignGeneratedIpv6CidrBlock = registerOutput<bool>(
      'assignGeneratedIpv6CidrBlock',
    );
    ipSource = registerOutput<String>('ipSource');
    ipv6AddressAttribute = registerOutput<String>('ipv6AddressAttribute');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6IpamPoolId = registerOutput<String?>('ipv6IpamPoolId');
    ipv6NetmaskLength = registerOutput<int?>('ipv6NetmaskLength');
    ipv6Pool = registerOutput<String>('ipv6Pool');
    region = registerOutput<String>('region');
    vpcId = registerOutput<String>('vpcId');
  }

  /// Gets an existing [VpcIpv6CidrBlockAssociation] resource's state with the given [name] and [id].
  static VpcIpv6CidrBlockAssociation get(
    String name,
    pulumi.Input<String> id, {
    VpcIpv6CidrBlockAssociationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VpcIpv6CidrBlockAssociation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VpcIpv6CidrBlockAssociation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    assignGeneratedIpv6CidrBlock = registerOutput<bool>(
      'assignGeneratedIpv6CidrBlock',
    );
    ipSource = registerOutput<String>('ipSource');
    ipv6AddressAttribute = registerOutput<String>('ipv6AddressAttribute');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6IpamPoolId = registerOutput<String?>('ipv6IpamPoolId');
    ipv6NetmaskLength = registerOutput<int?>('ipv6NetmaskLength');
    ipv6Pool = registerOutput<String>('ipv6Pool');
    region = registerOutput<String>('region');
    vpcId = registerOutput<String>('vpcId');
  }

  /// Creates a typed reference to an existing [VpcIpv6CidrBlockAssociation] resource.
  VpcIpv6CidrBlockAssociation.reference(String urn)
    : super(
        'aws:ec2/vpcIpv6CidrBlockAssociation:VpcIpv6CidrBlockAssociation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    assignGeneratedIpv6CidrBlock = registerOutput<bool>(
      'assignGeneratedIpv6CidrBlock',
    );
    ipSource = registerOutput<String>('ipSource');
    ipv6AddressAttribute = registerOutput<String>('ipv6AddressAttribute');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6IpamPoolId = registerOutput<String?>('ipv6IpamPoolId');
    ipv6NetmaskLength = registerOutput<int?>('ipv6NetmaskLength');
    ipv6Pool = registerOutput<String>('ipv6Pool');
    region = registerOutput<String>('region');
    vpcId = registerOutput<String>('vpcId');
  }
}
