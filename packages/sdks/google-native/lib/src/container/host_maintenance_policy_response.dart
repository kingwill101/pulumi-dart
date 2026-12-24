// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opportunistic_maintenance_strategy_response.dart';

/// HostMaintenancePolicy contains the maintenance policy for the hosts on which the GKE VMs run on.
class const HostMaintenancePolicyResponse({
  /// Specifies the frequency of planned maintenance events.
  required final pulumi.Input<String> maintenanceInterval,

  /// Strategy that will trigger maintenance on behalf of the customer.
  required final pulumi.Input<OpportunisticMaintenanceStrategyResponse>
  opportunisticMaintenanceStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceInterval': maintenanceInterval,
      'opportunisticMaintenanceStrategy':
          pulumi.Input.mapInputValue<
            OpportunisticMaintenanceStrategyResponse,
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
      opportunisticMaintenanceStrategy: pulumi.decodeObjectInput(
        map['opportunisticMaintenanceStrategy'],
        OpportunisticMaintenanceStrategyResponse.fromMap,
      ),
    );
  }
}
