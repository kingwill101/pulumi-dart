// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix({
  /// The base capacity that will always use Standard VMs to avoid risk of premature allocation.
  final pulumi.Input<int?>? standardCapacityBase,

  /// The percentage of target capacity that will use Standard VMs above standardCapacityBase.
  final pulumi.Input<int?>? standardCapacityPercentAboveBase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'standardCapacityBase': ?standardCapacityBase,
      'standardCapacityPercentAboveBase': ?standardCapacityPercentAboveBase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      standardCapacityBase: pulumi.decodeOptionalInput(
        map['standardCapacityBase'],
        pulumi.decodeInt,
      ),
      standardCapacityPercentAboveBase: pulumi.decodeOptionalInput(
        map['standardCapacityPercentAboveBase'],
        pulumi.decodeInt,
      ),
    );
  }
}
