import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_args.dart';
import 'network_interface_attachment.dart';
import 'network_interface_connection_tracking_specification.dart';
import 'network_interface_ena_srd_specification.dart';
import 'network_interface_state.dart';

/// Provides an Elastic network interface (ENI) resource.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.ec2.NetworkInterface("test", {
///     attachments: [{
///         instance: testAwsInstance.id,
///         deviceIndex: 1,
///     }],
///     subnetId: publicA.id,
///     privateIps: ["10.0.0.50"],
///     securityGroups: [web.id],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.ec2.NetworkInterface("test",
///     attachments=[{
///         "instance": test_aws_instance["id"],
///         "device_index": 1,
///     }],
///     subnet_id=public_a["id"],
///     private_ips=["10.0.0.50"],
///     security_groups=[web["id"]])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.Ec2.NetworkInterface("test", new()
///     {
///         Attachments = new[]
///         {
///             new Aws.Ec2.Inputs.NetworkInterfaceAttachmentArgs
///             {
///                 Instance = testAwsInstance.Id,
///                 DeviceIndex = 1,
///             },
///         },
///         SubnetId = publicA.Id,
///         PrivateIps = new[]
///         {
///             "10.0.0.50",
///         },
///         SecurityGroups = new[]
///         {
///             web.Id,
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
/// 		_, err := ec2.NewNetworkInterface(ctx, "test", &ec2.NetworkInterfaceArgs{
/// 			Attachments: ec2.NetworkInterfaceAttachmentTypeArray{
/// 				&ec2.NetworkInterfaceAttachmentTypeArgs{
/// 					Instance:    pulumi.Any(testAwsInstance.Id),
/// 					DeviceIndex: pulumi.Int(1),
/// 				},
/// 			},
/// 			SubnetId: pulumi.Any(publicA.Id),
/// 			PrivateIps: pulumi.StringArray{
/// 				pulumi.String("10.0.0.50"),
/// 			},
/// 			SecurityGroups: pulumi.StringArray{
/// 				web.Id,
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
/// resource "aws_ec2_network_interface" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   attachments {
///     instance     = testAwsInstance.id
///     device_index = 1
///   }
///   subnet_id       = publicA.id
///   private_ips     = ["10.0.0.50"]
///   security_groups = [web.id]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.NetworkInterface;
/// import com.pulumi.aws.ec2.NetworkInterfaceArgs;
/// import com.pulumi.aws.ec2.inputs.NetworkInterfaceAttachmentArgs;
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
///         var test = new NetworkInterface("test", NetworkInterfaceArgs.builder()
///             .attachments(NetworkInterfaceAttachmentArgs.builder()
///                 .instance(testAwsInstance.get("id"))
///                 .deviceIndex(1)
///                 .build())
///             .subnetId(publicA.get("id"))
///             .privateIps("10.0.0.50")
///             .securityGroups(web.get("id"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:ec2:NetworkInterface
///     properties:
///       attachments:
///         - instance: ${testAwsInstance.id}
///           deviceIndex: 1
///       subnetId: ${publicA.id}
///       privateIps:
///         - 10.0.0.50
///       securityGroups:
///         - ${web.id}
/// ```
///
///
/// ### Example of Managing Multiple IPs on a Network Interface
///
/// By default, private IPs are managed through the `privateIps` and `privateIpsCount` arguments which manage IPs as a set of IPs that are configured without regard to order. For a new network interface, the same primary IP address is consistently selected from a given set of addresses, regardless of the order provided. However, modifications of the set of addresses of an existing interface will not alter the current primary IP address unless it has been removed from the set.
///
/// In order to manage the private IPs as a sequentially ordered list, configure `privateIpListEnabled` to `true` and use `privateIpList` to manage the IPs. This will disable the `privateIps` and `privateIpsCount` settings, which must be removed from the config file but are still exported. Note that changing the first address of `privateIpList`, which is the primary, always requires a new interface.
///
/// If you are managing a specific set or list of IPs, instead of just using `privateIpsCount`, this is a potential workflow for also leveraging `privateIpsCount` to have AWS automatically assign additional IP addresses:
///
/// 1. Comment out `privateIps`, `privateIpList`, `privateIpListEnabled` in your configuration
/// 2. Set the desired `privateIpsCount` (count of the number of secondaries, the primary is not included)
/// 3. Apply to assign the extra IPs
/// 4. Remove `privateIpsCount` and restore your settings from the first step
/// 5. Add the new IPs to your current settings
/// 6. Apply again to update the stored state
///
/// This process can also be used to remove IP addresses in addition to the option of manually removing them. Adding IP addresses in a manually is more difficult because it requires knowledge of which addresses are available.
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `id` (String) ID of the network interface.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import Network Interfaces using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/networkInterface:NetworkInterface test eni-e5aa89a3
/// ```
class NetworkInterface extends pulumi.CustomResource {
  /// ARN of the network interface.
  late final pulumi.Output<String> arn;

  /// Configuration block to define the attachment of the ENI. See `attachment` Block below for more details!
  late final pulumi.Output<List<NetworkInterfaceAttachment>> attachments;

  /// Configures the [connection tracking timeouts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-connection-tracking.html#connection-tracking-timeouts) for the network interface. See `connectionTrackingSpecification` Block below for more details.
  late final pulumi.Output<NetworkInterfaceConnectionTrackingSpecification>
  connectionTrackingSpecification;

  /// Description for the network interface.
  late final pulumi.Output<String?> description;

  /// Configures ENA Express for the network interface. The ENI must be attached to an instance to configure ENA Express. See `enaSrdSpecification` Block below for more details.
  late final pulumi.Output<NetworkInterfaceEnaSrdSpecification?>
  enaSrdSpecification;

  /// Enables assigning a primary IPv6 Global Unicast Address (GUA) to the network interface (ENI) in dual-stack or IPv6-only subnets. This ensures the instance attached to the ENI retains a consistent IPv6 address. Once enabled, the first IPv6 GUA becomes the primary IPv6 address and cannot be disabled. The primary IPv6 address remains assigned until the instance is terminated or the ENI is detached. Enabling and subsequent disabling forces recreation of the ENI.
  late final pulumi.Output<bool> enablePrimaryIpv6;

  /// Type of network interface to create. Set to `efa` for Elastic Fabric Adapter. Changing `interfaceType` will cause the resource to be destroyed and re-created.
  late final pulumi.Output<String> interfaceType;

  /// Number of IPv4 prefixes that AWS automatically assigns to the network interface.
  late final pulumi.Output<int> ipv4PrefixCount;

  /// One or more IPv4 prefixes assigned to the network interface.
  late final pulumi.Output<List<String>> ipv4Prefixes;

  /// Number of IPv6 addresses to assign to a network interface. You can't use this option if specifying specific `ipv6Addresses`. If your subnet has the AssignIpv6AddressOnCreation attribute set to `true`, you can specify `0` to override this setting.
  late final pulumi.Output<int> ipv6AddressCount;

  /// Whether `ipv6AddressList` is allowed and controls the IPs to assign to the ENI and `ipv6Addresses` and `ipv6AddressCount` become read-only. Default is `false`.
  late final pulumi.Output<bool?> ipv6AddressListEnabled;

  /// List of private IPs to assign to the ENI in sequential order.
  late final pulumi.Output<List<String>> ipv6AddressLists;

  /// One or more specific IPv6 addresses from the IPv6 CIDR block range of your subnet. Addresses are assigned without regard to order. You can't use this option if you're specifying `ipv6AddressCount`.
  late final pulumi.Output<List<String>> ipv6Addresses;

  /// Number of IPv6 prefixes that AWS automatically assigns to the network interface.
  late final pulumi.Output<int> ipv6PrefixCount;

  /// One or more IPv6 prefixes assigned to the network interface.
  late final pulumi.Output<List<String>> ipv6Prefixes;

  /// MAC address of the network interface.
  late final pulumi.Output<String> macAddress;

  /// ARN of the Outpost.
  late final pulumi.Output<String> outpostArn;

  /// AWS account ID of the owner of the network interface.
  late final pulumi.Output<String> ownerId;

  /// Private DNS name of the network interface (IPv4).
  late final pulumi.Output<String> privateDnsName;

  /// Primary private IP address of the network interface within the subnet.
  late final pulumi.Output<String> privateIp;

  /// Whether `privateIpList` is allowed and controls the IPs to assign to the ENI and `privateIps` and `privateIpsCount` become read-only. Default is `false`.
  late final pulumi.Output<bool?> privateIpListEnabled;

  /// List of private IPs to assign to the ENI in sequential order. Requires setting `privateIpListEnabled` to `true`.
  late final pulumi.Output<List<String>> privateIpLists;

  /// List of private IPs to assign to the ENI without regard to order.
  late final pulumi.Output<List<String>> privateIps;

  /// Number of secondary private IPs to assign to the ENI. The total number of private IPs will be 1 + `privateIpsCount`, as a primary private IP will be assigned to an ENI by default.
  late final pulumi.Output<int> privateIpsCount;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// List of security group IDs to assign to the ENI.
  late final pulumi.Output<List<String>> securityGroups;

  /// Whether to enable source destination checking for the ENI. Default true.
  late final pulumi.Output<bool?> sourceDestCheck;

  /// Subnet ID to create the ENI in.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> subnetId;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [NetworkInterface].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [NetworkInterface]. {@macro pulumi_ec2_network_interface_network_interface_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  NetworkInterface(
    String name, {
    NetworkInterfaceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/networkInterface:NetworkInterface',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    attachments = registerOutput<List<NetworkInterfaceAttachment>>(
      'attachments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceAttachment.fromMap),
      ),
    );
    connectionTrackingSpecification =
        registerOutput<NetworkInterfaceConnectionTrackingSpecification>(
          'connectionTrackingSpecification',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            NetworkInterfaceConnectionTrackingSpecification.fromMap,
          ),
        );
    description = registerOutput<String?>('description');
    enaSrdSpecification = registerOutput<NetworkInterfaceEnaSrdSpecification?>(
      'enaSrdSpecification',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        NetworkInterfaceEnaSrdSpecification.fromMap,
      ),
    );
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    interfaceType = registerOutput<String>('interfaceType');
    ipv4PrefixCount = registerOutput<int>('ipv4PrefixCount');
    ipv4Prefixes = registerOutput<List<String>>(
      'ipv4Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6AddressListEnabled = registerOutput<bool?>('ipv6AddressListEnabled');
    ipv6AddressLists = registerOutput<List<String>>(
      'ipv6AddressLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6Addresses = registerOutput<List<String>>(
      'ipv6Addresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6PrefixCount = registerOutput<int>('ipv6PrefixCount');
    ipv6Prefixes = registerOutput<List<String>>(
      'ipv6Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    macAddress = registerOutput<String>('macAddress');
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsName = registerOutput<String>('privateDnsName');
    privateIp = registerOutput<String>('privateIp');
    privateIpListEnabled = registerOutput<bool?>('privateIpListEnabled');
    privateIpLists = registerOutput<List<String>>(
      'privateIpLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIps = registerOutput<List<String>>(
      'privateIps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIpsCount = registerOutput<int>('privateIpsCount');
    region = registerOutput<String>('region');
    securityGroups = registerOutput<List<String>>(
      'securityGroups',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    subnetId = registerOutput<String>('subnetId');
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

  /// Gets an existing [NetworkInterface] resource's state with the given [name] and [id].
  static NetworkInterface get(
    String name,
    pulumi.Input<String> id, {
    NetworkInterfaceState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return NetworkInterface._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  NetworkInterface._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/networkInterface:NetworkInterface',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    attachments = registerOutput<List<NetworkInterfaceAttachment>>(
      'attachments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceAttachment.fromMap),
      ),
    );
    connectionTrackingSpecification =
        registerOutput<NetworkInterfaceConnectionTrackingSpecification>(
          'connectionTrackingSpecification',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            NetworkInterfaceConnectionTrackingSpecification.fromMap,
          ),
        );
    description = registerOutput<String?>('description');
    enaSrdSpecification = registerOutput<NetworkInterfaceEnaSrdSpecification?>(
      'enaSrdSpecification',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        NetworkInterfaceEnaSrdSpecification.fromMap,
      ),
    );
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    interfaceType = registerOutput<String>('interfaceType');
    ipv4PrefixCount = registerOutput<int>('ipv4PrefixCount');
    ipv4Prefixes = registerOutput<List<String>>(
      'ipv4Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6AddressListEnabled = registerOutput<bool?>('ipv6AddressListEnabled');
    ipv6AddressLists = registerOutput<List<String>>(
      'ipv6AddressLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6Addresses = registerOutput<List<String>>(
      'ipv6Addresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6PrefixCount = registerOutput<int>('ipv6PrefixCount');
    ipv6Prefixes = registerOutput<List<String>>(
      'ipv6Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    macAddress = registerOutput<String>('macAddress');
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsName = registerOutput<String>('privateDnsName');
    privateIp = registerOutput<String>('privateIp');
    privateIpListEnabled = registerOutput<bool?>('privateIpListEnabled');
    privateIpLists = registerOutput<List<String>>(
      'privateIpLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIps = registerOutput<List<String>>(
      'privateIps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIpsCount = registerOutput<int>('privateIpsCount');
    region = registerOutput<String>('region');
    securityGroups = registerOutput<List<String>>(
      'securityGroups',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    subnetId = registerOutput<String>('subnetId');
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

  /// Creates a typed reference to an existing [NetworkInterface] resource.
  NetworkInterface.reference(String urn)
    : super(
        'aws:ec2/networkInterface:NetworkInterface',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    attachments = registerOutput<List<NetworkInterfaceAttachment>>(
      'attachments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceAttachment.fromMap),
      ),
    );
    connectionTrackingSpecification =
        registerOutput<NetworkInterfaceConnectionTrackingSpecification>(
          'connectionTrackingSpecification',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            NetworkInterfaceConnectionTrackingSpecification.fromMap,
          ),
        );
    description = registerOutput<String?>('description');
    enaSrdSpecification = registerOutput<NetworkInterfaceEnaSrdSpecification?>(
      'enaSrdSpecification',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        NetworkInterfaceEnaSrdSpecification.fromMap,
      ),
    );
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    interfaceType = registerOutput<String>('interfaceType');
    ipv4PrefixCount = registerOutput<int>('ipv4PrefixCount');
    ipv4Prefixes = registerOutput<List<String>>(
      'ipv4Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6AddressListEnabled = registerOutput<bool?>('ipv6AddressListEnabled');
    ipv6AddressLists = registerOutput<List<String>>(
      'ipv6AddressLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6Addresses = registerOutput<List<String>>(
      'ipv6Addresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ipv6PrefixCount = registerOutput<int>('ipv6PrefixCount');
    ipv6Prefixes = registerOutput<List<String>>(
      'ipv6Prefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    macAddress = registerOutput<String>('macAddress');
    outpostArn = registerOutput<String>('outpostArn');
    ownerId = registerOutput<String>('ownerId');
    privateDnsName = registerOutput<String>('privateDnsName');
    privateIp = registerOutput<String>('privateIp');
    privateIpListEnabled = registerOutput<bool?>('privateIpListEnabled');
    privateIpLists = registerOutput<List<String>>(
      'privateIpLists',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIps = registerOutput<List<String>>(
      'privateIps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateIpsCount = registerOutput<int>('privateIpsCount');
    region = registerOutput<String>('region');
    securityGroups = registerOutput<List<String>>(
      'securityGroups',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    subnetId = registerOutput<String>('subnetId');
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
