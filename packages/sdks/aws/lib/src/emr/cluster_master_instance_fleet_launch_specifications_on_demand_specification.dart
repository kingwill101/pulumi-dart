// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMasterInstanceFleetLaunchSpecificationsOnDemandSpecification({
  /// Specifies the strategy to use in launching On-Demand instance fleets. Currently, the only option is `lowest-price` (the default), which launches the lowest price first.
  required final pulumi.Input<String> allocationStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allocationStrategy': allocationStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
