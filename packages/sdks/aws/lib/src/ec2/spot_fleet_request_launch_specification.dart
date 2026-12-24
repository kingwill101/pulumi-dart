// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spot_fleet_request_launch_specification_ebs_block_device.dart';
import 'spot_fleet_request_launch_specification_ephemeral_block_device.dart';
import 'spot_fleet_request_launch_specification_root_block_device.dart';

class const SpotFleetRequestLaunchSpecification({
  required final pulumi.Input<String> ami,
  final pulumi.Input<bool?>? associatePublicIpAddress,

  /// The availability zone in which to place the request.
  final pulumi.Input<String?>? availabilityZone,
  final pulumi.Input<List<SpotFleetRequestLaunchSpecificationEbsBlockDevice>?>?
  ebsBlockDevices,
  final pulumi.Input<bool?>? ebsOptimized,
  final pulumi.Input<
    List<SpotFleetRequestLaunchSpecificationEphemeralBlockDevice>?
  >?
  ephemeralBlockDevices,
  final pulumi.Input<String?>? iamInstanceProfile,
  final pulumi.Input<String?>? iamInstanceProfileArn,

  /// The type of instance to request.
  required final pulumi.Input<String> instanceType,
  final pulumi.Input<String?>? keyName,
  final pulumi.Input<bool?>? monitoring,
  final pulumi.Input<String?>? placementGroup,
  final pulumi.Input<String?>? placementTenancy,
  final pulumi.Input<List<SpotFleetRequestLaunchSpecificationRootBlockDevice>?>?
  rootBlockDevices,

  /// The maximum bid price per unit hour.
  final pulumi.Input<String?>? spotPrice,

  /// The subnet in which to launch the requested instance.
  final pulumi.Input<String?>? subnetId,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? userData,
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// The capacity added to the fleet by a fulfilled request.
  final pulumi.Input<String?>? weightedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ami': ami,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'availabilityZone': ?availabilityZone,
      'ebsBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchSpecificationEbsBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ebsBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchSpecificationEbsBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ebsOptimized': ?ebsOptimized,
      'ephemeralBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchSpecificationEphemeralBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ephemeralBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchSpecificationEphemeralBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iamInstanceProfile': ?iamInstanceProfile,
      'iamInstanceProfileArn': ?iamInstanceProfileArn,
      'instanceType': instanceType,
      'keyName': ?keyName,
      'monitoring': ?monitoring,
      'placementGroup': ?placementGroup,
      'placementTenancy': ?placementTenancy,
      'rootBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchSpecificationRootBlockDevice>,
            List<Map<String, dynamic>>
          >(
            rootBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchSpecificationRootBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spotPrice': ?spotPrice,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'userData': ?userData,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'weightedCapacity': ?weightedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ami: pulumi.decodeInput(map['ami'], pulumi.decodeString),
      associatePublicIpAddress: pulumi.decodeOptionalInput(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      ebsBlockDevices: pulumi.decodeOptionalInput(
        map['ebsBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchSpecificationEbsBlockDevice.fromMap,
        ),
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      ephemeralBlockDevices: pulumi.decodeOptionalInput(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchSpecificationEphemeralBlockDevice.fromMap,
        ),
      ),
      iamInstanceProfile: pulumi.decodeOptionalInput(
        map['iamInstanceProfile'],
        pulumi.decodeString,
      ),
      iamInstanceProfileArn: pulumi.decodeOptionalInput(
        map['iamInstanceProfileArn'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      monitoring: pulumi.decodeOptionalInput(
        map['monitoring'],
        pulumi.decodeBool,
      ),
      placementGroup: pulumi.decodeOptionalInput(
        map['placementGroup'],
        pulumi.decodeString,
      ),
      placementTenancy: pulumi.decodeOptionalInput(
        map['placementTenancy'],
        pulumi.decodeString,
      ),
      rootBlockDevices: pulumi.decodeOptionalInput(
        map['rootBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchSpecificationRootBlockDevice.fromMap,
        ),
      ),
      spotPrice: pulumi.decodeOptionalInput(
        map['spotPrice'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weightedCapacity: pulumi.decodeOptionalInput(
        map['weightedCapacity'],
        pulumi.decodeString,
      ),
    );
  }
}
