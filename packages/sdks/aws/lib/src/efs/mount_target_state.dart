// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MountTarget resources.
class const MountTargetState({
  /// The unique and consistent identifier of the Availability Zone (AZ) that the mount target resides in.
  final pulumi.Input<String?>? availabilityZoneId,

  /// The name of the Availability Zone (AZ) that the mount target resides in.
  final pulumi.Input<String?>? availabilityZoneName,

  /// The DNS name for the EFS file system.
  final pulumi.Input<String?>? dnsName,

  /// ARN of the file system.
  final pulumi.Input<String?>? fileSystemArn,

  /// The ID of the file system for which the mount target is intended.
  final pulumi.Input<String?>? fileSystemId,

  /// The address (within the address range of the specified subnet) at
  /// which the file system may be mounted via the mount target.
  final pulumi.Input<String?>? ipAddress,

  /// IP address type for the mount target. Valid values are `IPV4_ONLY` (only IPv4 addresses), `IPV6_ONLY` (only IPv6 addresses), and `DUAL_STACK` (dual-stack, both IPv4 and IPv6 addresses). Defaults to `IPV4_ONLY`.
  final pulumi.Input<String?>? ipAddressType,

  /// IPv6 address to use. Valid only when `ipAddressType` is set to `IPV6_ONLY` or `DUAL_STACK`.
  final pulumi.Input<String?>? ipv6Address,

  /// The DNS name for the given subnet/AZ per [documented convention](http://docs.aws.amazon.com/efs/latest/ug/mounting-fs-mount-cmd-dns-name.html).
  final pulumi.Input<String?>? mountTargetDnsName,

  /// The ID of the network interface that Amazon EFS created when it created the mount target.
  final pulumi.Input<String?>? networkInterfaceId,

  /// AWS account ID that owns the resource.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of up to 5 VPC security group IDs (that must
  /// be for the same VPC as subnet specified) in effect for the mount target.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The ID of the subnet to add the mount target in.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': ?availabilityZoneId,
      'availabilityZoneName': ?availabilityZoneName,
      'dnsName': ?dnsName,
      'fileSystemArn': ?fileSystemArn,
      'fileSystemId': ?fileSystemId,
      'ipAddress': ?ipAddress,
      'ipAddressType': ?ipAddressType,
      'ipv6Address': ?ipv6Address,
      'mountTargetDnsName': ?mountTargetDnsName,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availabilityZoneName: pulumi.decodeOptionalInput(
        map['availabilityZoneName'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      fileSystemArn: pulumi.decodeOptionalInput(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      mountTargetDnsName: pulumi.decodeOptionalInput(
        map['mountTargetDnsName'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
