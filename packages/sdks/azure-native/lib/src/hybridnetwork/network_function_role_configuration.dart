// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_profile.dart';
import 'network_interface.dart';
import 'os_profile.dart';
import 'storage_profile.dart';

/// Network function role configuration.
class const NetworkFunctionRoleConfiguration({
  /// Specifies the custom settings for the virtual machine.
  final pulumi.Input<CustomProfile?>? customProfile,

  /// The network interface configurations.
  final pulumi.Input<List<NetworkInterface>?>? networkInterfaces,

  /// Specifies the operating system settings for the role instance. This value can be updated during the deployment of network function.
  final pulumi.Input<OsProfile?>? osProfile,

  /// The name of the network function role.
  final pulumi.Input<String?>? roleName,

  /// Role type.
  final pulumi.Input<dynamic>? roleType,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// The user parameters for customers. The format of user data parameters has to be matched with the provided user data template.
  final pulumi.Input<dynamic>? userDataParameters,

  /// The user data template for customers. This is a json schema template describing the format and data type of user data parameters.
  final pulumi.Input<dynamic>? userDataTemplate,

  /// The size of the virtual machine.
  final pulumi.Input<dynamic>? virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProfile':
          ?pulumi.Input.mapOptionalInputValue<
            CustomProfile,
            Map<String, dynamic>
          >(customProfile, (value) => value.toMap()),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<NetworkInterface, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'roleName': ?roleName,
      'roleType': ?roleType,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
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
        CustomProfile.fromMap,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(value, NetworkInterface.fromMap),
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OsProfile.fromMap,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(map['roleType'], (value) => value),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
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
        (value) => value,
      ),
    );
  }
}
