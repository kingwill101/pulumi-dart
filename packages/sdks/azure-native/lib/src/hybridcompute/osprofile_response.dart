// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'osprofile_response_linux_configuration.dart';
import 'osprofile_response_windows_configuration.dart';

/// Specifies the operating system settings for the hybrid machine.
class const OSProfileResponse({
  /// Specifies the host OS name of the hybrid machine.
  required final pulumi.Input<String> computerName,

  /// Specifies the linux configuration for update management.
  final pulumi.Input<OSProfileResponseLinuxConfiguration?>? linuxConfiguration,

  /// Specifies the windows configuration for update management.
  final pulumi.Input<OSProfileResponseWindowsConfiguration?>?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': computerName,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OSProfileResponseLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OSProfileResponseWindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      linuxConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxConfiguration'],
        OSProfileResponseLinuxConfiguration.fromMap,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        OSProfileResponseWindowsConfiguration.fromMap,
      ),
    );
  }
}
