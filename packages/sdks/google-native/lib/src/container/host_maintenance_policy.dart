// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_maintenance_policy_maintenance_interval.dart';
import 'opportunistic_maintenance_strategy.dart';

/// HostMaintenancePolicy contains the maintenance policy for the hosts on which the GKE VMs run on.
class const HostMaintenancePolicy({
  /// Specifies the frequency of planned maintenance events.
  final pulumi.Input<HostMaintenancePolicyMaintenanceInterval?>?
  maintenanceInterval,

  /// Strategy that will trigger maintenance on behalf of the customer.
  final pulumi.Input<OpportunisticMaintenanceStrategy?>?
  opportunisticMaintenanceStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceInterval':
          ?pulumi.Input.mapOptionalInputValue<
            HostMaintenancePolicyMaintenanceInterval,
            String
          >(maintenanceInterval, (value) => value.wireValue),
      'opportunisticMaintenanceStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            OpportunisticMaintenanceStrategy,
            Map<String, dynamic>
          >(opportunisticMaintenanceStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceInterval: pulumi.decodeEnumOptionalInput(
        map['maintenanceInterval'],
        HostMaintenancePolicyMaintenanceInterval.fromValue,
      ),
      opportunisticMaintenanceStrategy: pulumi.decodeOptionalObjectInput(
        map['opportunisticMaintenanceStrategy'],
        OpportunisticMaintenanceStrategy.fromMap,
      ),
    );
  }
}
