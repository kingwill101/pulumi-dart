// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_maintenance_policy_exclusion_until_end_of_support.dart';

class const ClusterNodePoolMaintenancePolicy({
  /// Maintenance exclusion until the end of support.
  final pulumi.Input<
    List<ClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport>?
  >?
  exclusionUntilEndOfSupports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionUntilEndOfSupports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport>,
            List<Map<String, dynamic>>
          >(
            exclusionUntilEndOfSupports,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionUntilEndOfSupports: pulumi.decodeOptionalInput(
        map['exclusionUntilEndOfSupports'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport.fromMap,
        ),
      ),
    );
  }
}
