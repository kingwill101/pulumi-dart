// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_maintenance_policy_exclusion_until_end_of_support.dart';

class const NodePoolMaintenancePolicy({
  /// When enabled, the node pool will not be automatically upgraded by GKE until the node pool version's end of support date. Structure is documented below.
  final pulumi.Input<
    List<NodePoolMaintenancePolicyExclusionUntilEndOfSupport>?
  >?
  exclusionUntilEndOfSupports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionUntilEndOfSupports':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolMaintenancePolicyExclusionUntilEndOfSupport>,
            List<Map<String, dynamic>>
          >(
            exclusionUntilEndOfSupports,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolMaintenancePolicyExclusionUntilEndOfSupport,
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
          NodePoolMaintenancePolicyExclusionUntilEndOfSupport.fromMap,
        ),
      ),
    );
  }
}
