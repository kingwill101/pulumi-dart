// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelVpc({
  final pulumi.Input<List<String>?>? availabilityZones,
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// List of public address allocation IDs to associate with ENIs created in the output VPC. Specify one for `SINGLE_PIPELINE`, two for `STANDARD` channels.
  required final pulumi.Input<List<String>> publicAddressAllocationIds,

  /// List of up to 5 EC2 VPC security group IDs to attach to the output VPC network interfaces. The VPC default security group is used if none are specified.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// List of VPC subnet IDs from the same VPC. For a `STANDARD` channel, subnet IDs must map to two unique availability zones.
  required final pulumi.Input<List<String>> subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'networkInterfaceIds': ?networkInterfaceIds,
      'publicAddressAllocationIds': publicAddressAllocationIds,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkInterfaceIds: pulumi.decodeOptionalInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicAddressAllocationIds: pulumi.decodeInput(
        map['publicAddressAllocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
