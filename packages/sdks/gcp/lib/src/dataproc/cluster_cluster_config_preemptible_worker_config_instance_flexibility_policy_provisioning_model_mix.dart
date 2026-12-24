// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix({
  /// The base capacity that will always use Standard VMs to avoid risk of more preemption than the minimum capacity you need. Dataproc will create only standard VMs until it reaches standardCapacityBase, then it will start using standardCapacityPercentAboveBase to mix Spot with Standard VMs. eg. If 15 instances are requested and standardCapacityBase is 5, Dataproc will create 5 standard VMs and then start mixing spot and standard VMs for remaining 10 instances.
  final pulumi.Input<int?>? standardCapacityBase,

  /// The percentage of target capacity that should use Standard VM. The remaining percentage will use Spot VMs. The percentage applies only to the capacity above standardCapacityBase. eg. If 15 instances are requested and standardCapacityBase is 5 and standardCapacityPercentAboveBase is 30, Dataproc will create 5 standard VMs and then start mixing spot and standard VMs for remaining 10 instances. The mix will be 30% standard and 70% spot.
  /// - - -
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
