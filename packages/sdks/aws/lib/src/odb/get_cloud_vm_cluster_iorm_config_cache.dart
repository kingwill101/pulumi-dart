// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_cluster_iorm_config_cache_db_plan.dart';

class const GetCloudVmClusterIormConfigCache({
  /// List of IORM (I/O Resource Manager) database plans for the VM cluster. See `dbPlans` Block below.
  required final pulumi.Input<List<GetCloudVmClusterIormConfigCacheDbPlan>>
  dbPlans,

  /// Additional information about the current lifecycle state of the IORM configuration.
  required final pulumi.Input<String> lifecycleDetails,

  /// Current lifecycle state of the IORM configuration.
  required final pulumi.Input<String> lifecycleState,

  /// Current value for the IORM objective.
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
