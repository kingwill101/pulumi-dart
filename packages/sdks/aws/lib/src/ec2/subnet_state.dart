// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Subnet resources.
class const SubnetState({
  /// The ARN of the subnet.
  final pulumi.Input<String?>? arn,

  /// Specify true to indicate
  /// that network interfaces created in the specified subnet should be
  /// assigned an IPv6 address. Default is `false`
  final pulumi.Input<bool?>? assignIpv6AddressOnCreation,

  /// AZ for the subnet.
  final pulumi.Input<String?>? availabilityZone,

  /// AZ ID of the subnet. This argument is not supported in all regions or partitions. If necessary, use `availabilityZone` instead.
  final pulumi.Input<String?>? availabilityZoneId,

  /// The IPv4 CIDR block for the subnet.
  final pulumi.Input<String?>? cidrBlock,

  /// The customer owned IPv4 address pool. Typically used with the `mapCustomerOwnedIpOnLaunch` argument. The `outpostArn` argument must be specified when configured.
  final pulumi.Input<String?>? customerOwnedIpv4Pool,

  /// Indicates whether DNS queries made to the Amazon-provided DNS Resolver in this subnet should return synthetic IPv6 addresses for IPv4-only destinations. Default: `false`.
  final pulumi.Input<bool?>? enableDns64,

  /// Indicates the device position for local network interfaces in this subnet. For example, 1 indicates local network interfaces in this subnet are the secondary network interface (eth1). A local network interface cannot be the primary network interface (eth0).
  final pulumi.Input<int?>? enableLniAtDeviceIndex,

  /// Indicates whether to respond to DNS queries for instance hostnames with DNS A records. Default: `false`.
  final pulumi.Input<bool?>? enableResourceNameDnsARecordOnLaunch,

  /// Indicates whether to respond to DNS queries for instance hostnames with DNS AAAA records. Default: `false`.
  final pulumi.Input<bool?>? enableResourceNameDnsAaaaRecordOnLaunch,

  /// ID of an IPv4 VPC Resource Planning IPAM Pool. The CIDR of this pool is used to allocate the CIDR for the subnet.
  final pulumi.Input<String?>? ipv4IpamPoolId,

  /// Netmask. Requires specifying a `ipv4IpamPoolId`.
  final pulumi.Input<int?>? ipv4NetmaskLength,

  /// The IPv6 network range for the subnet,
  /// in CIDR notation. The subnet size must use a /64 prefix length. If the existing IPv6 subnet was created with `assignIpv6AddressOnCreation = true`, changing this value will force resource recreation.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// The association ID for the IPv6 CIDR block.
  final pulumi.Input<String?>? ipv6CidrBlockAssociationId,

  /// ID of an IPv6 VPC Resource Planning IPAM Pool. The CIDR of this pool is used to allocate the CIDR for the subnet.
  final pulumi.Input<String?>? ipv6IpamPoolId,

  /// Indicates whether to create an IPv6-only subnet. Default: `false`.
  final pulumi.Input<bool?>? ipv6Native,

  /// Netmask. Requires specifying a `ipv6IpamPoolId`. Valid values are from 44 to 64 in increments of 4.
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// Specify `true` to indicate that network interfaces created in the subnet should be assigned a customer owned IP address. The `customerOwnedIpv4Pool` and `outpostArn` arguments must be specified when set to `true`. Default is `false`.
  final pulumi.Input<bool?>? mapCustomerOwnedIpOnLaunch,

  /// Specify true to indicate that instances launched into the subnet should be assigned a public IP address. Default is `false`.
  final pulumi.Input<bool?>? mapPublicIpOnLaunch,

  /// Internet connectivity that the Automated Internet Firewall applies to the subnet: `az-unsupported`, `bidirectional`, `exclude`, `flexible` or `outbound-only`. Only set if the subnet's VPC has a firewall. AWS Network Security Manager sets this from the policy's `igwFirewallConfig`.
  final pulumi.Input<String?>? networkFirewallConnectivityType,

  /// ARN of the Outpost.
  final pulumi.Input<String?>? outpostArn,

  /// The ID of the AWS account that owns the subnet.
  final pulumi.Input<String?>? ownerId,

  /// The type of hostnames to assign to instances in the subnet at launch. For IPv6-only subnets, an instance DNS name must be based on the instance ID. For dual-stack and IPv4-only subnets, you can specify whether DNS names use the instance IPv4 address or the instance ID. Valid values: `ip-name`, `resource-name`.
  final pulumi.Input<String?>? privateDnsHostnameTypeOnLaunch,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The VPC ID.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assignIpv6AddressOnCreation': ?assignIpv6AddressOnCreation,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'cidrBlock': ?cidrBlock,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'enableDns64': ?enableDns64,
      'enableLniAtDeviceIndex': ?enableLniAtDeviceIndex,
      'enableResourceNameDnsARecordOnLaunch':
          ?enableResourceNameDnsARecordOnLaunch,
      'enableResourceNameDnsAaaaRecordOnLaunch':
          ?enableResourceNameDnsAaaaRecordOnLaunch,
      'ipv4IpamPoolId': ?ipv4IpamPoolId,
      'ipv4NetmaskLength': ?ipv4NetmaskLength,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockAssociationId': ?ipv6CidrBlockAssociationId,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6Native': ?ipv6Native,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'mapCustomerOwnedIpOnLaunch': ?mapCustomerOwnedIpOnLaunch,
      'mapPublicIpOnLaunch': ?mapPublicIpOnLaunch,
      'networkFirewallConnectivityType': ?networkFirewallConnectivityType,
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'privateDnsHostnameTypeOnLaunch': ?privateDnsHostnameTypeOnLaunch,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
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
      customerOwnedIpv4Pool: pulumi.decodeOptionalInput(
        map['customerOwnedIpv4Pool'],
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
      enableResourceNameDnsARecordOnLaunch: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsARecordOnLaunch'],
        pulumi.decodeBool,
      ),
      enableResourceNameDnsAaaaRecordOnLaunch: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsAaaaRecordOnLaunch'],
        pulumi.decodeBool,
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
      ipv6CidrBlockAssociationId: pulumi.decodeOptionalInput(
        map['ipv6CidrBlockAssociationId'],
        pulumi.decodeString,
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
      mapCustomerOwnedIpOnLaunch: pulumi.decodeOptionalInput(
        map['mapCustomerOwnedIpOnLaunch'],
        pulumi.decodeBool,
      ),
      mapPublicIpOnLaunch: pulumi.decodeOptionalInput(
        map['mapPublicIpOnLaunch'],
        pulumi.decodeBool,
      ),
      networkFirewallConnectivityType: pulumi.decodeOptionalInput(
        map['networkFirewallConnectivityType'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      privateDnsHostnameTypeOnLaunch: pulumi.decodeOptionalInput(
        map['privateDnsHostnameTypeOnLaunch'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
