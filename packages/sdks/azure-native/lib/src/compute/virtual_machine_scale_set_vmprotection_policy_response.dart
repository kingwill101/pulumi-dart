// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The protection policy of a virtual machine scale set VM.
class const VirtualMachineScaleSetVMProtectionPolicyResponse({
  /// Indicates that the virtual machine scale set VM shouldn't be considered for deletion during a scale-in operation.
  final pulumi.Input<bool?>? protectFromScaleIn,

  /// Indicates that model updates or actions (including scale-in) initiated on the virtual machine scale set should not be applied to the virtual machine scale set VM.
  final pulumi.Input<bool?>? protectFromScaleSetActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protectFromScaleIn': ?protectFromScaleIn,
      'protectFromScaleSetActions': ?protectFromScaleSetActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protectFromScaleIn: pulumi.decodeOptionalInput(
        map['protectFromScaleIn'],
        pulumi.decodeBool,
      ),
      protectFromScaleSetActions: pulumi.decodeOptionalInput(
        map['protectFromScaleSetActions'],
        pulumi.decodeBool,
      ),
    );
  }
}
