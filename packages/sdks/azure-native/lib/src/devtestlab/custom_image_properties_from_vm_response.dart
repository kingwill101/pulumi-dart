// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_os_info_response.dart';
import 'windows_os_info_response.dart';

/// Properties for creating a custom image from a virtual machine.
class const CustomImagePropertiesFromVmResponse({
  /// The Linux OS information of the VM.
  final pulumi.Input<LinuxOsInfoResponse?>? linuxOsInfo,

  /// The source vm identifier.
  final pulumi.Input<String?>? sourceVmId,

  /// The Windows OS information of the VM.
  final pulumi.Input<WindowsOsInfoResponse?>? windowsOsInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxOsInfo':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxOsInfoResponse,
            Map<String, dynamic>
          >(linuxOsInfo, (value) => value.toMap()),
      'sourceVmId': ?sourceVmId,
      'windowsOsInfo':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsOsInfoResponse,
            Map<String, dynamic>
          >(windowsOsInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxOsInfo: pulumi.decodeOptionalObjectInput(
        map['linuxOsInfo'],
        LinuxOsInfoResponse.fromMap,
      ),
      sourceVmId: pulumi.decodeOptionalInput(
        map['sourceVmId'],
        pulumi.decodeString,
      ),
      windowsOsInfo: pulumi.decodeOptionalObjectInput(
        map['windowsOsInfo'],
        WindowsOsInfoResponse.fromMap,
      ),
    );
  }
}
