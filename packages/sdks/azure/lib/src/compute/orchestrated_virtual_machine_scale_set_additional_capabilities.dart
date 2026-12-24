// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetAdditionalCapabilities({
  /// Should the capacity to enable Data Disks of the `UltraSSD_LRS` storage account type be supported on this Virtual Machine Scale Set? Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? ultraSsdEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ultraSsdEnabled': ?ultraSsdEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ultraSsdEnabled: pulumi.decodeOptionalInput(
        map['ultraSsdEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
