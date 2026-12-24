// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_config_response.dart';

/// Describes the virtual machines used to build and validate images
class ImageTemplateVmProfileResponse {
  /// Size of the OS disk in GB. Omit or specify 0 to use Azure's default OS disk size.
  final pulumi.Input<int?>? osDiskSizeGB;

  /// Optional array of resource IDs of user assigned managed identities to be configured on the build VM and validation VM. This may include the identity of the image template.
  final pulumi.Input<List<String>?>? userAssignedIdentities;

  /// Size of the virtual machine used to build, customize and capture images. Omit or specify empty string to use the default (Standard_D1_v2 for Gen1 images and Standard_D2ds_v4 for Gen2 images).
  final pulumi.Input<String?>? vmSize;

  /// Optional configuration of the virtual network to use to deploy the build VM and validation VM in. Omit if no specific virtual network needs to be used.
  final pulumi.Input<VirtualNetworkConfigResponse?>? vnetConfig;

  /// Creates a new [ImageTemplateVmProfileResponse].
  /// [osDiskSizeGB] Size of the OS disk in GB. Omit or specify 0 to use Azure's default OS disk size.
  /// [userAssignedIdentities] Optional array of resource IDs of user assigned managed identities to be configured on the build VM and validation VM. This may include the identity of the image template.
  /// [vmSize] Size of the virtual machine used to build, customize and capture images. Omit or specify empty string to use the default (Standard_D1_v2 for Gen1 images and Standard_D2ds_v4 for Gen2 images).
  /// [vnetConfig] Optional configuration of the virtual network to use to deploy the build VM and validation VM in. Omit if no specific virtual network needs to be used.
  new({
    pulumi.Input<int?>? osDiskSizeGB,
    this.userAssignedIdentities,
    pulumi.Input<String?>? vmSize,
    this.vnetConfig,
  }) : osDiskSizeGB = osDiskSizeGB ?? pulumi.Input.fromValue(0),
       vmSize = vmSize ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osDiskSizeGB': ?osDiskSizeGB,
      'userAssignedIdentities': ?userAssignedIdentities,
      'vmSize': ?vmSize,
      'vnetConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkConfigResponse,
            Map<String, dynamic>
          >(vnetConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osDiskSizeGB: pulumi.decodeOptionalInput(
        map['osDiskSizeGB'],
        pulumi.decodeInt,
      ),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
      vnetConfig: pulumi.decodeOptionalObjectInput(
        map['vnetConfig'],
        VirtualNetworkConfigResponse.fromMap,
      ),
    );
  }
}
