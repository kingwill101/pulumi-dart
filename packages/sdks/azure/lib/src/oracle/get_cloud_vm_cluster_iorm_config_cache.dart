// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_cluster_iorm_config_cache_db_plan.dart';

class const GetCloudVmClusterIormConfigCache({
  /// A `dbPlans` block as defined above.
  required final pulumi.Input<List<GetCloudVmClusterIormConfigCacheDbPlan>>
  dbPlans,

  /// Additional information about the current `lifecycleState`.
  required final pulumi.Input<String> lifecycleDetails,

  /// The current state of IORM configuration for the Exadata DB system.
  required final pulumi.Input<String> lifecycleState,

  /// The current value for the IORM objective. The default is `AUTO`.
  required final pulumi.Input<String> objective,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbPlans':
          pulumi.Input.mapInputValue<
            List<GetCloudVmClusterIormConfigCacheDbPlan>,
            List<Map<String, dynamic>>
          >(
            dbPlans,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudVmClusterIormConfigCacheDbPlan,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleDetails': lifecycleDetails,
      'lifecycleState': lifecycleState,
      'objective': objective,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbPlans: pulumi.decodeInput(
        map['dbPlans'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterIormConfigCacheDbPlan.fromMap,
        ),
      ),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      objective: pulumi.decodeInput(map['objective'], pulumi.decodeString),
    );
  }
}
