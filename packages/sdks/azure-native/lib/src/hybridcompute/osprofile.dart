// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'osprofile_linux_configuration.dart';
import 'osprofile_windows_configuration.dart';

/// Specifies the operating system settings for the hybrid machine.
class const OSProfile({
  /// Specifies the linux configuration for update management.
  final pulumi.Input<OSProfileLinuxConfiguration?>? linuxConfiguration,

  /// Specifies the windows configuration for update management.
  final pulumi.Input<OSProfileWindowsConfiguration?>? windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OSProfileLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OSProfileWindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxConfiguration'],
        OSProfileLinuxConfiguration.fromMap,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        OSProfileWindowsConfiguration.fromMap,
      ),
    );
  }
}
