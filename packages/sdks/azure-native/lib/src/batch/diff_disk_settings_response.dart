// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the ephemeral Disk Settings for the operating system disk used by the virtual machine.
class const DiffDiskSettingsResponse({
  /// This property can be used by user in the request to choose which location the operating system should be in. e.g., cache disk space for Ephemeral OS disk provisioning. For more information on Ephemeral OS disk size requirements, please refer to Ephemeral OS disk size requirements for Windows VMs at https://learn.microsoft.com/azure/virtual-machines/windows/ephemeral-os-disks#size-requirements and Linux VMs at https://learn.microsoft.com/azure/virtual-machines/linux/ephemeral-os-disks#size-requirements.
  final pulumi.Input<String?>? placement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'placement': ?placement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      placement: pulumi.decodeOptionalInput(
        map['placement'],
        pulumi.decodeString,
      ),
    );
  }
}
