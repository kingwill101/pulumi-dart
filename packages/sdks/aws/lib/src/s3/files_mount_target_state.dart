// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_mount_target_timeouts.dart';

/// Input properties used for looking up and filtering FilesMountTarget resources.
class const FilesMountTargetState({
  /// Availability Zone ID.
  final pulumi.Input<String?>? availabilityZoneId,

  /// File system ID. Changing this value forces replacement.
  final pulumi.Input<String?>? fileSystemId,

  /// IP address type.
  final pulumi.Input<String?>? ipAddressType,

  /// IPv4 address.
  final pulumi.Input<String?>? ipv4Address,

  /// IPv6 address.
  final pulumi.Input<String?>? ipv6Address,

  /// Network interface ID.
  final pulumi.Input<String?>? networkInterfaceId,

  /// AWS account ID of the owner.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Security group IDs.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Mount target status.
  final pulumi.Input<String?>? status,

  /// Status message.
  final pulumi.Input<String?>? statusMessage,

  /// Subnet ID. Changing this value forces replacement.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? subnetId,
  final pulumi.Input<FilesMountTargetTimeouts?>? timeouts,

  /// VPC ID.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': ?availabilityZoneId,
      'fileSystemId': ?fileSystemId,
      'ipAddressType': ?ipAddressType,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'subnetId': ?subnetId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FilesMountTargetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FilesMountTargetTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
