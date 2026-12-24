// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedScalingPolicyComputeLimit({
  /// The upper boundary of EC2 units. It is measured through VCPU cores or instances for instance groups and measured through units for instance fleets. Managed scaling activities are not allowed beyond this boundary. The limit only applies to the core and task nodes. The master node cannot be scaled after initial configuration.
  required final pulumi.Input<int> maximumCapacityUnits,

  /// The upper boundary of EC2 units for core node type in a cluster. It is measured through VCPU cores or instances for instance groups and measured through units for instance fleets. The core units are not allowed to scale beyond this boundary. The parameter is used to split capacity allocation between core and task nodes.
  final pulumi.Input<int?>? maximumCoreCapacityUnits,

  /// The upper boundary of On-Demand EC2 units. It is measured through VCPU cores or instances for instance groups and measured through units for instance fleets. The On-Demand units are not allowed to scale beyond this boundary. The parameter is used to split capacity allocation between On-Demand and Spot instances.
  final pulumi.Input<int?>? maximumOndemandCapacityUnits,

  /// The lower boundary of EC2 units. It is measured through VCPU cores or instances for instance groups and measured through units for instance fleets. Managed scaling activities are not allowed beyond this boundary. The limit only applies to the core and task nodes. The master node cannot be scaled after initial configuration.
  required final pulumi.Input<int> minimumCapacityUnits,

  /// The unit type used for specifying a managed scaling policy. Valid Values: `InstanceFleetUnits` | `Instances` | `VCPU`
  required final pulumi.Input<String> unitType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumCapacityUnits': maximumCapacityUnits,
      'maximumCoreCapacityUnits': ?maximumCoreCapacityUnits,
      'maximumOndemandCapacityUnits': ?maximumOndemandCapacityUnits,
      'minimumCapacityUnits': minimumCapacityUnits,
      'unitType': unitType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumCapacityUnits: pulumi.decodeInput(
        map['maximumCapacityUnits'],
        pulumi.decodeInt,
      ),
      maximumCoreCapacityUnits: pulumi.decodeOptionalInput(
        map['maximumCoreCapacityUnits'],
        pulumi.decodeInt,
      ),
      maximumOndemandCapacityUnits: pulumi.decodeOptionalInput(
        map['maximumOndemandCapacityUnits'],
        pulumi.decodeInt,
      ),
      minimumCapacityUnits: pulumi.decodeInput(
        map['minimumCapacityUnits'],
        pulumi.decodeInt,
      ),
      unitType: pulumi.decodeInput(map['unitType'], pulumi.decodeString),
    );
  }
}
