// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_default_subnet_default_subnet_args_doc}
/// The set of arguments for DefaultSubnet.
/// {@endtemplate}
/// {@macro pulumi_ec2_default_subnet_default_subnet_args_doc}
class const DefaultSubnetArgs({
  final pulumi.Input<bool?>? assignIpv6AddressOnCreation,

  /// is required
  /// * The `availabilityZoneId`, `cidrBlock` and `vpcId` arguments become computed attributes
  /// * The default value for `mapPublicIpOnLaunch` is `true`
  ///
  /// This resource supports the following additional arguments:
  required final pulumi.Input<String> availabilityZone,
  final pulumi.Input<String?>? customerOwnedIpv4Pool,
  final pulumi.Input<bool?>? enableDns64,
  final pulumi.Input<bool?>? enableResourceNameDnsARecordOnLaunch,
  final pulumi.Input<bool?>? enableResourceNameDnsAaaaRecordOnLaunch,

  /// Whether destroying the resource deletes the default subnet. Default: `false`
  final pulumi.Input<bool?>? forceDestroy,
  final pulumi.Input<String?>? ipv6CidrBlock,
  final pulumi.Input<bool?>? ipv6Native,
  final pulumi.Input<bool?>? mapCustomerOwnedIpOnLaunch,
  final pulumi.Input<bool?>? mapPublicIpOnLaunch,
  final pulumi.Input<String?>? privateDnsHostnameTypeOnLaunch,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignIpv6AddressOnCreation': ?assignIpv6AddressOnCreation,
      'availabilityZone': availabilityZone,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'enableDns64': ?enableDns64,
      'enableResourceNameDnsARecordOnLaunch':
          ?enableResourceNameDnsARecordOnLaunch,
      'enableResourceNameDnsAaaaRecordOnLaunch':
          ?enableResourceNameDnsAaaaRecordOnLaunch,
      'forceDestroy': ?forceDestroy,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6Native': ?ipv6Native,
      'mapCustomerOwnedIpOnLaunch': ?mapCustomerOwnedIpOnLaunch,
      'mapPublicIpOnLaunch': ?mapPublicIpOnLaunch,
      'privateDnsHostnameTypeOnLaunch': ?privateDnsHostnameTypeOnLaunch,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignIpv6AddressOnCreation: pulumi.decodeOptionalInput(
        map['assignIpv6AddressOnCreation'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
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
      enableResourceNameDnsARecordOnLaunch: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsARecordOnLaunch'],
        pulumi.decodeBool,
      ),
      enableResourceNameDnsAaaaRecordOnLaunch: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsAaaaRecordOnLaunch'],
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
      privateDnsHostnameTypeOnLaunch: pulumi.decodeOptionalInput(
        map['privateDnsHostnameTypeOnLaunch'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
