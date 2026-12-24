// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_profile_response_linux_configuration.dart';
import 'os_profile_response_windows_configuration.dart';

/// Specifies the operating system settings for the virtual machine.
class const OsProfileResponse({
  /// Gets or sets administrator username.
  final pulumi.Input<String?>? adminUsername,

  /// Gets or sets a value indicating whether the VM is ready for extension operations.
  required final pulumi.Input<bool> allowExtensionOperations,

  /// Gets or sets computer name.
  final pulumi.Input<String?>? computerName,

  /// Gets or sets the guestId.
  final pulumi.Input<String?>? guestId,

  /// Specifies the linux configuration for update management.
  final pulumi.Input<OsProfileResponseLinuxConfiguration?>? linuxConfiguration,

  /// Gets or sets os name.
  required final pulumi.Input<String> osName,

  /// Gets or sets the type of the os.
  final pulumi.Input<String?>? osType,

  /// Gets or sets the current running status of VMware Tools running in the guest operating system.
  required final pulumi.Input<String> toolsRunningStatus,

  /// Gets or sets the current version of VMware Tools.
  required final pulumi.Input<String> toolsVersion,

  /// Gets or sets the current version status of VMware Tools installed in the guest operating system.
  required final pulumi.Input<String> toolsVersionStatus,

  /// Specifies the windows configuration for update management.
  final pulumi.Input<OsProfileResponseWindowsConfiguration?>?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'allowExtensionOperations': allowExtensionOperations,
      'computerName': ?computerName,
      'guestId': ?guestId,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OsProfileResponseLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'osName': osName,
      'osType': ?osType,
      'toolsRunningStatus': toolsRunningStatus,
      'toolsVersion': toolsVersion,
      'toolsVersionStatus': toolsVersionStatus,
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OsProfileResponseWindowsConfiguration,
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
      allowExtensionOperations: pulumi.decodeInput(
        map['allowExtensionOperations'],
        pulumi.decodeBool,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      guestId: pulumi.decodeOptionalInput(map['guestId'], pulumi.decodeString),
      linuxConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxConfiguration'],
        OsProfileResponseLinuxConfiguration.fromMap,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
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
        OsProfileResponseWindowsConfiguration.fromMap,
      ),
    );
  }
}
