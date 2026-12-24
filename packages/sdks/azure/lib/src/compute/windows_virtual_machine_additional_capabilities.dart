// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineAdditionalCapabilities({
  /// Whether to enable the hibernation capability or not.
  final pulumi.Input<bool?>? hibernationEnabled,

  /// Should the capacity to enable Data Disks of the `UltraSSD_LRS` storage account type be supported on this Virtual Machine? Defaults to `false`.
  final pulumi.Input<bool?>? ultraSsdEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hibernationEnabled': ?hibernationEnabled,
      'ultraSsdEnabled': ?ultraSsdEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hibernationEnabled: pulumi.decodeOptionalInput(
        map['hibernationEnabled'],
        pulumi.decodeBool,
      ),
      ultraSsdEnabled: pulumi.decodeOptionalInput(
        map['ultraSsdEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
