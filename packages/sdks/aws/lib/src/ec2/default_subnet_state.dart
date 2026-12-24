// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DefaultSubnet resources.
class const DefaultSubnetState({
  final pulumi.Input<String?>? arn,
  final pulumi.Input<bool?>? assignIpv6AddressOnCreation,

  /// is required
  /// * The `availabilityZoneId`, `cidrBlock` and `vpcId` arguments become computed attributes
  /// * The default value for `mapPublicIpOnLaunch` is `true`
  ///
  /// This resource supports the following additional arguments:
  final pulumi.Input<String?>? availabilityZone,

  /// The AZ ID of the subnet
  final pulumi.Input<String?>? availabilityZoneId,

  /// The IPv4 CIDR block assigned to the subnet
  final pulumi.Input<String?>? cidrBlock,
  final pulumi.Input<String?>? customerOwnedIpv4Pool,
  final pulumi.Input<bool?>? enableDns64,
  final pulumi.Input<int?>? enableLniAtDeviceIndex,
  final pulumi.Input<bool?>? enableResourceNameDnsARecordOnLaunch,
  final pulumi.Input<bool?>? enableResourceNameDnsAaaaRecordOnLaunch,
  final pulumi.Input<bool?>? existingDefaultSubnet,

  /// Whether destroying the resource deletes the default subnet. Default: `false`
  final pulumi.Input<bool?>? forceDestroy,
  final pulumi.Input<String?>? ipv6CidrBlock,
  final pulumi.Input<String?>? ipv6CidrBlockAssociationId,
  final pulumi.Input<bool?>? ipv6Native,
  final pulumi.Input<bool?>? mapCustomerOwnedIpOnLaunch,
  final pulumi.Input<bool?>? mapPublicIpOnLaunch,

  /// Internet connectivity that the Automated Internet Firewall applies to the subnet: `az-unsupported`, `bidirectional`, `exclude`, `flexible` or `outbound-only`. Only set if the subnet's VPC has a firewall.
  final pulumi.Input<String?>? networkFirewallConnectivityType,
  final pulumi.Input<String?>? outpostArn,
  final pulumi.Input<String?>? ownerId,
  final pulumi.Input<String?>? privateDnsHostnameTypeOnLaunch,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The ID of the VPC the subnet is in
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
      'existingDefaultSubnet': ?existingDefaultSubnet,
      'forceDestroy': ?forceDestroy,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockAssociationId': ?ipv6CidrBlockAssociationId,
      'ipv6Native': ?ipv6Native,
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
      existingDefaultSubnet: pulumi.decodeOptionalInput(
        map['existingDefaultSubnet'],
        pulumi.decodeBool,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6CidrBlockAssociationId: pulumi.decodeOptionalInput(
        map['ipv6CidrBlockAssociationId'],
        pulumi.decodeString,
      ),
      ipv6Native: pulumi.decodeOptionalInput(
        map['ipv6Native'],
        pulumi.decodeBool,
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
