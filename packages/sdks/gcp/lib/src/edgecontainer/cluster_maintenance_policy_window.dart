// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_policy_window_recurring_window.dart';

class const ClusterMaintenancePolicyWindow({
  /// Represents an arbitrary window of time that recurs.
  /// Structure is documented below.
  required final pulumi.Input<ClusterMaintenancePolicyWindowRecurringWindow>
  recurringWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurringWindow':
          pulumi.Input.mapInputValue<
            ClusterMaintenancePolicyWindowRecurringWindow,
            Map<String, dynamic>
          >(recurringWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurringWindow: pulumi.decodeObjectInput(
        map['recurringWindow'],
        ClusterMaintenancePolicyWindowRecurringWindow.fromMap,
      ),
    );
  }
}
