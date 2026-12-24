// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_daily_cycle.dart';

/// A maintenance window for VMs. When set, we restrict our maintenance operations to this window.
class const ResourcePolicyVmMaintenancePolicyMaintenanceWindow({
  final pulumi.Input<ResourcePolicyDailyCycle?>? dailyMaintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyMaintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyDailyCycle,
            Map<String, dynamic>
          >(dailyMaintenanceWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyMaintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['dailyMaintenanceWindow'],
        ResourcePolicyDailyCycle.fromMap,
      ),
    );
  }
}
