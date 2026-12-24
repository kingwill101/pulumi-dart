// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult({
  /// Output only. Full machine-type names, e.g. `n1-standard-16`.
  final pulumi.Input<String?>? machineType,

  /// Output only. Number of VM provisioned with the corresponding machine_type.
  final pulumi.Input<int?>? vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'machineType': ?machineType, 'vmCount': ?vmCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      vmCount: pulumi.decodeOptionalInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
