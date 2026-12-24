// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Create network mappings input properties/behavior specific to Vmm to Azure Network mapping.
class const VmmToAzureCreateNetworkMappingInput({
  /// The instance type.
  /// Expected value is 'VmmToAzure'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceType': instanceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
