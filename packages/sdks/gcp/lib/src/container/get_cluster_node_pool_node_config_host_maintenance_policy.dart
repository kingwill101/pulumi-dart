// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_host_maintenance_policy_opportunistic_maintenance_strategy.dart';

class const GetClusterNodePoolNodeConfigHostMaintenancePolicy({
  /// Specifies the frequency of planned maintenance events. One of: "MAINTENANCE_INTERVAL_UNSPECIFIED", "AS_NEEDED", "PERIODIC".
  required final pulumi.Input<String> maintenanceInterval,

  /// Strategy that will trigger maintenance on behalf of the customer.
  required final pulumi.Input<
    List<
      GetClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy
    >
  >
  opportunisticMaintenanceStrategies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceInterval': maintenanceInterval,
      'opportunisticMaintenanceStrategies':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy
            >,
            List<Map<String, dynamic>>
          >(
            opportunisticMaintenanceStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      opportunisticMaintenanceStrategies: pulumi.decodeInput(
        map['opportunisticMaintenanceStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigHostMaintenancePolicyOpportunisticMaintenanceStrategy
              .fromMap,
        ),
      ),
    );
  }
}
