// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// E2E Network Mapping fabric specific settings.
class const VmmToVmmNetworkMappingSettingsResponse({
  /// Gets the Instance type.
  /// Expected value is 'VmmToVmm'.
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
