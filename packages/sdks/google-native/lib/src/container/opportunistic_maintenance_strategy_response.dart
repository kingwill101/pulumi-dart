// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy that will trigger maintenance on behalf of the customer.
class const OpportunisticMaintenanceStrategyResponse({
  /// The window of time that opportunistic maintenance can run. Example: A setting of 14 days implies that opportunistic maintenance can only be ran in the 2 weeks leading up to the scheduled maintenance date. Setting 28 days allows opportunistic maintenance to run at any time in the scheduled maintenance window (all `PERIODIC` maintenance is set 28 days in advance).
  required final pulumi.Input<String> maintenanceAvailabilityWindow,

  /// The minimum nodes required to be available in a pool. Blocks maintenance if it would cause the number of running nodes to dip below this value.
  required final pulumi.Input<String> minNodesPerPool,

  /// The amount of time that a node can remain idle (no customer owned workloads running), before triggering maintenance.
  required final pulumi.Input<String> nodeIdleTimeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceAvailabilityWindow': maintenanceAvailabilityWindow,
      'minNodesPerPool': minNodesPerPool,
      'nodeIdleTimeWindow': nodeIdleTimeWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceAvailabilityWindow: pulumi.decodeInput(
        map['maintenanceAvailabilityWindow'],
        pulumi.decodeString,
      ),
      minNodesPerPool: pulumi.decodeInput(
        map['minNodesPerPool'],
        pulumi.decodeString,
      ),
      nodeIdleTimeWindow: pulumi.decodeInput(
        map['nodeIdleTimeWindow'],
        pulumi.decodeString,
      ),
    );
  }
}
