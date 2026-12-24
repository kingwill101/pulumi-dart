import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_subnet_args.dart';
import 'default_subnet_state.dart';

/// Provides a resource to manage a [default subnet](http://docs.aws.amazon.com/AmazonVPC/latest/UserGuide/default-vpc.html#default-vpc-basics) in the current region.
///
/// **This is an advanced resource** and has special caveats to be aware of when using it. Please read this document in its entirety before using this resource.
///
/// The `aws.ec2.DefaultSubnet` resource behaves differently from normal resources in that if a default subnet exists in the specified Availability Zone, this provider does not _create_ this resource, but instead "adopts" it into management.
/// If no default subnet exists, this provider creates a new default subnet.
/// By default, `pulumi destroy` does not delete the default subnet but does remove the resource from the state.
/// Set the `forceDestroy` argument to `true` to delete the default subnet.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const defaultAz1 = new aws.ec2.DefaultSubnet("default_az1", {
///     availabilityZone: "us-west-2a",
///     tags: {
///         Name: "Default subnet for us-west-2a",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// default_az1 = aws.ec2.DefaultSubnet("default_az1",
///     availability_zone="us-west-2a",
///     tags={
///         "Name": "Default subnet for us-west-2a",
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
///     var defaultAz1 = new Aws.Ec2.DefaultSubnet("default_az1", new()
///     {
///         AvailabilityZone = "us-west-2a",
///         Tags =
///         {
///             { "Name", "Default subnet for us-west-2a" },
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
/// 		_, err := ec2.NewDefaultSubnet(ctx, "default_az1", &ec2.DefaultSubnetArgs{
/// 			AvailabilityZone: pulumi.String("us-west-2a"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Default subnet for us-west-2a"),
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
/// resource "aws_ec2_default_subnet" "default_az1" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   availability_zone = "us-west-2a"
///   tags = {
///     "Name" = "Default subnet for us-west-2a"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.DefaultSubnet;
/// import com.pulumi.aws.ec2.DefaultSubnetArgs;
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
///         var defaultAz1 = new DefaultSubnet("defaultAz1", DefaultSubnetArgs.builder()
///             .availabilityZone("us-west-2a")
///             .tags(Map.of("Name", "Default subnet for us-west-2a"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   defaultAz1:
///     type: aws:ec2:DefaultSubnet
///     name: default_az1
///     properties:
///       availabilityZone: us-west-2a
///       tags:
///         Name: Default subnet for us-west-2a
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import subnets using the subnet `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/defaultSubnet:DefaultSubnet public_subnet subnet-9d4a7b6c
/// ```
class DefaultSubnet extends pulumi.CustomResource {
  late final pulumi.Output<String> arn;
  late final pulumi.Output<bool?> assignIpv6AddressOnCreation;

  /// is required
  /// * The `availabilityZoneId`, `cidrBlock` and `vpcId` arguments become computed attributes
  /// * The default value for `mapPublicIpOnLaunch` is `true`
  ///
  /// This resource supports the following additional arguments:
  late final pulumi.Output<String> availabilityZone;

  /// The AZ ID of the subnet
  late final pulumi.Output<String> availabilityZoneId;

  /// The IPv4 CIDR block assigned to the subnet
  late final pulumi.Output<String> cidrBlock;
  late final pulumi.Output<String?> customerOwnedIpv4Pool;
  late final pulumi.Output<bool?> enableDns64;
  late final pulumi.Output<int> enableLniAtDeviceIndex;
  late final pulumi.Output<bool?> enableResourceNameDnsARecordOnLaunch;
  late final pulumi.Output<bool?> enableResourceNameDnsAaaaRecordOnLaunch;
  late final pulumi.Output<bool> existingDefaultSubnet;

  /// Whether destroying the resource deletes the default subnet. Default: `false`
  late final pulumi.Output<bool?> forceDestroy;
  late final pulumi.Output<String> ipv6CidrBlock;
  late final pulumi.Output<String> ipv6CidrBlockAssociationId;
  late final pulumi.Output<bool?> ipv6Native;
  late final pulumi.Output<bool?> mapCustomerOwnedIpOnLaunch;
  late final pulumi.Output<bool?> mapPublicIpOnLaunch;

  /// Internet connectivity that the Automated Internet Firewall applies to the subnet: `az-unsupported`, `bidirectional`, `exclude`, `flexible` or `outbound-only`. Only set if the subnet's VPC has a firewall.
  late final pulumi.Output<String> networkFirewallConnectivityType;
  late final pulumi.Output<String> outpostArn;
  late final pulumi.Output<String> ownerId;
  late final pulumi.Output<String> privateDnsHostnameTypeOnLaunch;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  late final pulumi.Output<String> region;
  late final pulumi.Output<Map<String, String>?> tags;
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// The ID of the VPC the subnet is in
  late final pulumi.Output<String> vpcId;

  /// Creates a new [DefaultSubnet].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DefaultSubnet]. {@macro pulumi_ec2_default_subnet_default_subnet_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DefaultSubnet(
    String name, {
    DefaultSubnetArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/defaultSubnet:DefaultSubnet',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    assignIpv6AddressOnCreation = registerOutput<bool?>(
      'assignIpv6AddressOnCreation',
    );
    availabilityZone = registerOutput<String>('availabilityZone');
    availabilityZoneId = registerOutput<String>('availabilityZoneId');
    cidrBlock = registerOutput<String>('cidrBlock');
    customerOwnedIpv4Pool = registerOutput<String?>('customerOwnedIpv4Pool');
    enableDns64 = registerOutput<bool?>('enableDns64');
    enableLniAtDeviceIndex = registerOutput<int>('enableLniAtDeviceIndex');
    enableResourceNameDnsARecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsARecordOnLaunch',
    );
    enableResourceNameDnsAaaaRecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsAaaaRecordOnLaunch',
    );
    existingDefaultSubnet = registerOutput<bool>('existingDefaultSubnet');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6CidrBlockAssociationId = registerOutput<String>(
      'ipv6CidrBlockAssociationId',
    );
    ipv6Native = registerOutput<bool?>('ipv6Native');
    mapCustomerOwnedIpOnLaunch = registerOutput<bool?>(
      'mapCustomerOwnedIpOnLaunch',
    );
    mapPublicIpOnLaunch = registerOutput<bool?>('mapPublicIpOnLaunch');
    networkFirewallConnectivityType = registerOutput<String>(
      'networkFirewallConnectivityType',
    );
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsHostnameTypeOnLaunch = registerOutput<String>(
      'privateDnsHostnameTypeOnLaunch',
    );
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
    vpcId = registerOutput<String>('vpcId');
  }

  /// Gets an existing [DefaultSubnet] resource's state with the given [name] and [id].
  static DefaultSubnet get(
    String name,
    pulumi.Input<String> id, {
    DefaultSubnetState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DefaultSubnet._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DefaultSubnet._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/defaultSubnet:DefaultSubnet',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    assignIpv6AddressOnCreation = registerOutput<bool?>(
      'assignIpv6AddressOnCreation',
    );
    availabilityZone = registerOutput<String>('availabilityZone');
    availabilityZoneId = registerOutput<String>('availabilityZoneId');
    cidrBlock = registerOutput<String>('cidrBlock');
    customerOwnedIpv4Pool = registerOutput<String?>('customerOwnedIpv4Pool');
    enableDns64 = registerOutput<bool?>('enableDns64');
    enableLniAtDeviceIndex = registerOutput<int>('enableLniAtDeviceIndex');
    enableResourceNameDnsARecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsARecordOnLaunch',
    );
    enableResourceNameDnsAaaaRecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsAaaaRecordOnLaunch',
    );
    existingDefaultSubnet = registerOutput<bool>('existingDefaultSubnet');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6CidrBlockAssociationId = registerOutput<String>(
      'ipv6CidrBlockAssociationId',
    );
    ipv6Native = registerOutput<bool?>('ipv6Native');
    mapCustomerOwnedIpOnLaunch = registerOutput<bool?>(
      'mapCustomerOwnedIpOnLaunch',
    );
    mapPublicIpOnLaunch = registerOutput<bool?>('mapPublicIpOnLaunch');
    networkFirewallConnectivityType = registerOutput<String>(
      'networkFirewallConnectivityType',
    );
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsHostnameTypeOnLaunch = registerOutput<String>(
      'privateDnsHostnameTypeOnLaunch',
    );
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
    vpcId = registerOutput<String>('vpcId');
  }

  /// Creates a typed reference to an existing [DefaultSubnet] resource.
  DefaultSubnet.reference(String urn)
    : super(
        'aws:ec2/defaultSubnet:DefaultSubnet',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    assignIpv6AddressOnCreation = registerOutput<bool?>(
      'assignIpv6AddressOnCreation',
    );
    availabilityZone = registerOutput<String>('availabilityZone');
    availabilityZoneId = registerOutput<String>('availabilityZoneId');
    cidrBlock = registerOutput<String>('cidrBlock');
    customerOwnedIpv4Pool = registerOutput<String?>('customerOwnedIpv4Pool');
    enableDns64 = registerOutput<bool?>('enableDns64');
    enableLniAtDeviceIndex = registerOutput<int>('enableLniAtDeviceIndex');
    enableResourceNameDnsARecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsARecordOnLaunch',
    );
    enableResourceNameDnsAaaaRecordOnLaunch = registerOutput<bool?>(
      'enableResourceNameDnsAaaaRecordOnLaunch',
    );
    existingDefaultSubnet = registerOutput<bool>('existingDefaultSubnet');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    ipv6CidrBlock = registerOutput<String>('ipv6CidrBlock');
    ipv6CidrBlockAssociationId = registerOutput<String>(
      'ipv6CidrBlockAssociationId',
    );
    ipv6Native = registerOutput<bool?>('ipv6Native');
    mapCustomerOwnedIpOnLaunch = registerOutput<bool?>(
      'mapCustomerOwnedIpOnLaunch',
    );
    mapPublicIpOnLaunch = registerOutput<bool?>('mapPublicIpOnLaunch');
    networkFirewallConnectivityType = registerOutput<String>(
      'networkFirewallConnectivityType',
    );
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsHostnameTypeOnLaunch = registerOutput<String>(
      'privateDnsHostnameTypeOnLaunch',
    );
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
    vpcId = registerOutput<String>('vpcId');
  }
}
