// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_profile_response.dart';
import 'network_interface_response.dart';
import 'os_profile_response.dart';
import 'storage_profile_response.dart';

/// Network function role configuration.
class const NetworkFunctionRoleConfigurationResponse({
  /// Specifies the custom settings for the virtual machine.
  final pulumi.Input<CustomProfileResponse?>? customProfile,

  /// The network interface configurations.
  final pulumi.Input<List<NetworkInterfaceResponse>?>? networkInterfaces,

  /// Specifies the operating system settings for the role instance. This value can be updated during the deployment of network function.
  final pulumi.Input<OsProfileResponse?>? osProfile,

  /// The name of the network function role.
  final pulumi.Input<String?>? roleName,

  /// Role type.
  final pulumi.Input<String?>? roleType,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<StorageProfileResponse?>? storageProfile,

  /// The user parameters for customers. The format of user data parameters has to be matched with the provided user data template.
  final pulumi.Input<dynamic>? userDataParameters,

  /// The user data template for customers. This is a json schema template describing the format and data type of user data parameters.
  final pulumi.Input<dynamic>? userDataTemplate,

  /// The size of the virtual machine.
  final pulumi.Input<String?>? virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProfile':
          ?pulumi.Input.mapOptionalInputValue<
            CustomProfileResponse,
            Map<String, dynamic>
          >(customProfile, (value) => value.toMap()),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OsProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'roleName': ?roleName,
      'roleType': ?roleType,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'userDataParameters': ?userDataParameters,
      'userDataTemplate': ?userDataTemplate,
      'virtualMachineSize': ?virtualMachineSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProfile: pulumi.decodeOptionalObjectInput(
        map['customProfile'],
        CustomProfileResponse.fromMap,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfileResponse.fromMap,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(
        map['roleType'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      userDataParameters: pulumi.decodeOptionalInput(
        map['userDataParameters'],
        (value) => value,
      ),
      userDataTemplate: pulumi.decodeOptionalInput(
        map['userDataTemplate'],
        (value) => value,
      ),
      virtualMachineSize: pulumi.decodeOptionalInput(
        map['virtualMachineSize'],
        pulumi.decodeString,
      ),
    );
  }
}
