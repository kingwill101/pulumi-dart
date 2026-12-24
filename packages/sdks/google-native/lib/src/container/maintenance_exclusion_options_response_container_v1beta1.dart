// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the Maintenance exclusion option.
class const MaintenanceExclusionOptionsResponseContainerV1beta1({
  /// Scope specifies the upgrade scope which upgrades are blocked by the exclusion.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scope: pulumi.decodeInput(map['scope'], pulumi.decodeString));
  }
}
