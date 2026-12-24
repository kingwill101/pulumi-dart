// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_configuration_response.dart';

/// Specifies the operating system settings for the virtual machine.
class const OsProfileForVMInstanceResponse({
  /// Gets or sets administrator username.
  final pulumi.Input<String?>? adminUsername,

  /// Gets or sets computer name.
  final pulumi.Input<String?>? computerName,

  /// Gets or sets the guestId.
  final pulumi.Input<String?>? guestId,

  /// Gets or sets os sku.
  required final pulumi.Input<String> osSku,

  /// Gets or sets the type of the os.
  final pulumi.Input<String?>? osType,

  /// Gets or sets the current running status of VMware Tools running in the guest operating system.
  required final pulumi.Input<String> toolsRunningStatus,

  /// Gets or sets the current version of VMware Tools.
  required final pulumi.Input<String> toolsVersion,

  /// Gets or sets the current version status of VMware Tools installed in the guest operating system.
  required final pulumi.Input<String> toolsVersionStatus,

  /// Windows Configuration.
  final pulumi.Input<WindowsConfigurationResponse?>? windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'computerName': ?computerName,
      'guestId': ?guestId,
      'osSku': osSku,
      'osType': ?osType,
      'toolsRunningStatus': toolsRunningStatus,
      'toolsVersion': toolsVersion,
      'toolsVersionStatus': toolsVersionStatus,
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsConfigurationResponse,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      guestId: pulumi.decodeOptionalInput(map['guestId'], pulumi.decodeString),
      osSku: pulumi.decodeInput(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      toolsRunningStatus: pulumi.decodeInput(
        map['toolsRunningStatus'],
        pulumi.decodeString,
      ),
      toolsVersion: pulumi.decodeInput(
        map['toolsVersion'],
        pulumi.decodeString,
      ),
      toolsVersionStatus: pulumi.decodeInput(
        map['toolsVersionStatus'],
        pulumi.decodeString,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        WindowsConfigurationResponse.fromMap,
      ),
    );
  }
}
