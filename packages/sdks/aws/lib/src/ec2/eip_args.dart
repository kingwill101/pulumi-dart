// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_eip_eip_args_doc}
/// The set of arguments for Eip.
/// {@endtemplate}
/// {@macro pulumi_ec2_eip_eip_args_doc}
class const EipArgs({
  /// IP address from an EC2 BYOIP pool. This option is only available for VPC EIPs.
  final pulumi.Input<String?>? address,

  /// User-specified primary or secondary private IP address to associate with the Elastic IP address. If no private IP address is specified, the Elastic IP address is associated with the primary private IP address.
  final pulumi.Input<String?>? associateWithPrivateIp,

  /// ID  of a customer-owned address pool. For more on customer owned IP addressed check out [Customer-owned IP addresses guide](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-networking-components.html#ip-addressing).
  final pulumi.Input<String?>? customerOwnedIpv4Pool,

  /// Indicates if this EIP is for use in VPC (`vpc`).
  final pulumi.Input<String?>? domain,

  /// EC2 instance ID.
  final pulumi.Input<String?>? instance,

  /// The ID of an IPAM pool which has an Amazon-provided or BYOIP public IPv4 CIDR provisioned to it.
  final pulumi.Input<String?>? ipamPoolId,

  /// Location from which the IP address is advertised. Use this parameter to limit the address to this location.
  final pulumi.Input<String?>? networkBorderGroup,

  /// Network interface ID to associate with.
  final pulumi.Input<String?>? networkInterface,

  /// EC2 IPv4 address pool identifier or `amazon`.
  /// This option is only available for VPC EIPs.
  final pulumi.Input<String?>? publicIpv4Pool,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. Tags can only be applied to EIPs in a VPC. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **NOTE:** You can specify either the `instance` ID or the `networkInterface` ID, but not both.
  /// Including both will **not** return an error from the AWS API, but will have undefined behavior.
  /// See the relevant [AssociateAddress API Call](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_AssociateAddress.html) for more information.
  ///
  /// &gt; **NOTE:** Specifying both `publicIpv4Pool` and `address` won't cause an error, however, only `address` will be used if both options are defined as the API only requires one of the two.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'associateWithPrivateIp': ?associateWithPrivateIp,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'domain': ?domain,
      'instance': ?instance,
      'ipamPoolId': ?ipamPoolId,
      'networkBorderGroup': ?networkBorderGroup,
      'networkInterface': ?networkInterface,
      'publicIpv4Pool': ?publicIpv4Pool,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      associateWithPrivateIp: pulumi.decodeOptionalInput(
        map['associateWithPrivateIp'],
        pulumi.decodeString,
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptionalInput(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      ipamPoolId: pulumi.decodeOptionalInput(
        map['ipamPoolId'],
        pulumi.decodeString,
      ),
      networkBorderGroup: pulumi.decodeOptionalInput(
        map['networkBorderGroup'],
        pulumi.decodeString,
      ),
      networkInterface: pulumi.decodeOptionalInput(
        map['networkInterface'],
        pulumi.decodeString,
      ),
      publicIpv4Pool: pulumi.decodeOptionalInput(
        map['publicIpv4Pool'],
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
