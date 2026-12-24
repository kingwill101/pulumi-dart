// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_maintenance_policy_exclusion_until_end_of_support.dart';

class const GetClusterNodePoolMaintenancePolicy({
  /// Maintenance exclusion until the end of support.
  required final pulumi.Input<
    List<GetClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport>
  >
  exclusionUntilEndOfSupports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionUntilEndOfSupports':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport>,
            List<Map<String, dynamic>>
          >(
            exclusionUntilEndOfSupports,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionUntilEndOfSupports: pulumi.decodeInput(
        map['exclusionUntilEndOfSupports'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport.fromMap,
        ),
      ),
    );
  }
}
