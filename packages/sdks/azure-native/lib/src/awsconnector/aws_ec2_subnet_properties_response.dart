// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_dns_name_options_on_launch_model_properties_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2Subnet
class const AwsEc2SubnetPropertiesResponse({
  /// Indicates whether a network interface created in this subnet receives an IPv6 address. The default value is ``false``. If you specify ``AssignIpv6AddressOnCreation``, you must also specify an IPv6 CIDR block.
  final pulumi.Input<bool?>? assignIpv6AddressOnCreation,

  /// The Availability Zone of the subnet. If you update this property, you must also update the ``CidrBlock`` property.
  final pulumi.Input<String?>? availabilityZone,

  /// The AZ ID of the subnet.
  final pulumi.Input<String?>? availabilityZoneId,

  /// The IPv4 CIDR block assigned to the subnet. If you update this property, we create a new subnet, and then delete the existing one.
  final pulumi.Input<String?>? cidrBlock,

  /// Indicates whether DNS queries made to the Amazon-provided DNS Resolver in this subnet should return synthetic IPv6 addresses for IPv4-only destinations. For more information, see [DNS64 and NAT64](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html#nat-gateway-nat64-dns64) in the *User Guide*.
  final pulumi.Input<bool?>? enableDns64,

  /// Indicates the device position for local network interfaces in this subnet. For example, ``1`` indicates local network interfaces in this subnet are the secondary network interface (eth1).
  final pulumi.Input<int?>? enableLniAtDeviceIndex,

  /// An IPv4 IPAM pool ID for the subnet.
  final pulumi.Input<String?>? ipv4IpamPoolId,

  /// An IPv4 netmask length for the subnet.
  final pulumi.Input<int?>? ipv4NetmaskLength,

  /// The IPv6 CIDR block. If you specify ``AssignIpv6AddressOnCreation``, you must also specify an IPv6 CIDR block.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// The IPv6 network ranges for the subnet, in CIDR notation.
  final pulumi.Input<List<String>?>? ipv6CidrBlocks,

  /// An IPv6 IPAM pool ID for the subnet.
  final pulumi.Input<String?>? ipv6IpamPoolId,

  /// Indicates whether this is an IPv6 only subnet. For more information, see [Subnet basics](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Subnets.html#subnet-basics) in the *User Guide*.
  final pulumi.Input<bool?>? ipv6Native,

  /// An IPv6 netmask length for the subnet.
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// Indicates whether instances launched in this subnet receive a public IPv4 address. The default value is ``false``.  AWS charges for all public IPv4 addresses, including public IPv4 addresses associated with running instances and Elastic IP addresses. For more information, see the *Public IPv4 Address* tab on the [VPC pricing page](https://aws.amazon.com/vpc/pricing/).
  final pulumi.Input<bool?>? mapPublicIpOnLaunch,

  /// Property networkAclAssociationId
  final pulumi.Input<String?>? networkAclAssociationId,

  /// The Amazon Resource Name (ARN) of the Outpost.
  final pulumi.Input<String?>? outpostArn,

  /// The hostname type for EC2 instances launched into this subnet and how DNS A and AAAA record queries to the instances should be handled. For more information, see [Amazon EC2 instance hostname types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-naming.html) in the *User Guide*. Available options:  +  EnableResourceNameDnsAAAARecord (true | false)  +  EnableResourceNameDnsARecord (true | false)  +  HostnameType (ip-name | resource-name)
  final pulumi.Input<PrivateDnsNameOptionsOnLaunchModelPropertiesResponse?>?
  privateDnsNameOptionsOnLaunch,

  /// Property subnetId
  final pulumi.Input<String?>? subnetId,

  /// Any tags assigned to the subnet.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The ID of the VPC the subnet is in. If you update this property, you must also update the ``CidrBlock`` property.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignIpv6AddressOnCreation': ?assignIpv6AddressOnCreation,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'cidrBlock': ?cidrBlock,
      'enableDns64': ?enableDns64,
      'enableLniAtDeviceIndex': ?enableLniAtDeviceIndex,
      'ipv4IpamPoolId': ?ipv4IpamPoolId,
      'ipv4NetmaskLength': ?ipv4NetmaskLength,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlocks': ?ipv6CidrBlocks,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6Native': ?ipv6Native,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'mapPublicIpOnLaunch': ?mapPublicIpOnLaunch,
      'networkAclAssociationId': ?networkAclAssociationId,
      'outpostArn': ?outpostArn,
      'privateDnsNameOptionsOnLaunch':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateDnsNameOptionsOnLaunchModelPropertiesResponse,
            Map<String, dynamic>
          >(privateDnsNameOptionsOnLaunch, (value) => value.toMap()),
      'subnetId': ?subnetId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignIpv6AddressOnCreation: pulumi.decodeOptionalInput(
        map['assignIpv6AddressOnCreation'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      enableDns64: pulumi.decodeOptionalInput(
        map['enableDns64'],
        pulumi.decodeBool,
      ),
      enableLniAtDeviceIndex: pulumi.decodeOptionalInput(
        map['enableLniAtDeviceIndex'],
        pulumi.decodeInt,
      ),
      ipv4IpamPoolId: pulumi.decodeOptionalInput(
        map['ipv4IpamPoolId'],
        pulumi.decodeString,
      ),
      ipv4NetmaskLength: pulumi.decodeOptionalInput(
        map['ipv4NetmaskLength'],
        pulumi.decodeInt,
      ),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6CidrBlocks: pulumi.decodeOptionalInput(
        map['ipv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6IpamPoolId: pulumi.decodeOptionalInput(
        map['ipv6IpamPoolId'],
        pulumi.decodeString,
      ),
      ipv6Native: pulumi.decodeOptionalInput(
        map['ipv6Native'],
        pulumi.decodeBool,
      ),
      ipv6NetmaskLength: pulumi.decodeOptionalInput(
        map['ipv6NetmaskLength'],
        pulumi.decodeInt,
      ),
      mapPublicIpOnLaunch: pulumi.decodeOptionalInput(
        map['mapPublicIpOnLaunch'],
        pulumi.decodeBool,
      ),
      networkAclAssociationId: pulumi.decodeOptionalInput(
        map['networkAclAssociationId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      privateDnsNameOptionsOnLaunch: pulumi.decodeOptionalObjectInput(
        map['privateDnsNameOptionsOnLaunch'],
        PrivateDnsNameOptionsOnLaunchModelPropertiesResponse.fromMap,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
