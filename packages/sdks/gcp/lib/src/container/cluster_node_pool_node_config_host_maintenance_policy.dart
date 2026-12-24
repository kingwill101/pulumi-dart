// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_node_config_host_maintenance_policy_opportunistic_maintenance_strategy.dart';

class const ClusterNodePoolNodeConfigHostMaintenancePolicy({
  /// Specifies the frequency of planned maintenance events. Possible values are `MAINTENANCE_INTERVAL_UNSPECIFIED`, `AS_NEEDED`, and `PERIODIC`.
  required final pulumi.Input<String> maintenanceInterval,

  /// Strategy that will trigger maintenance on behalf of the customer. Structure is documented below.
  final pulumi.Input<
    ClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy?
  >?
  opportunisticMaintenanceStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceInterval': maintenanceInterval,
      'opportunisticMaintenanceStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy,
            Map<String, dynamic>
          >(opportunisticMaintenanceStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      opportunisticMaintenanceStrategy: pulumi.decodeOptionalObjectInput(
        map['opportunisticMaintenanceStrategy'],
        ClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy
            .fromMap,
      ),
    );
  }
}
