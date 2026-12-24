// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_policy_maintenance_exclusion_window.dart';

class const ClusterMaintenancePolicyMaintenanceExclusion({
  /// A unique (per cluster) id for the window.
  final pulumi.Input<String?>? id,

  /// Represents an arbitrary window of time.
  /// Structure is documented below.
  final pulumi.Input<ClusterMaintenancePolicyMaintenanceExclusionWindow?>?
  window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'window':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMaintenancePolicyMaintenanceExclusionWindow,
            Map<String, dynamic>
          >(window, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      window: pulumi.decodeOptionalObjectInput(
        map['window'],
        ClusterMaintenancePolicyMaintenanceExclusionWindow.fromMap,
      ),
    );
  }
}
