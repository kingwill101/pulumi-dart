// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_cloud_vm_cluster_iorm_config_cache_db_plan.dart';

class GetCloudVmClusterIormConfigCache {
  /// List of IORM (I/O Resource Manager) database plans for the VM cluster. See `dbPlans` Block below.
  final pulumi.Input<List<GetCloudVmClusterIormConfigCacheDbPlan>> dbPlans;
  /// Additional information about the current lifecycle state of the IORM configuration.
  final pulumi.Input<String> lifecycleDetails;
  /// Current lifecycle state of the IORM configuration.
  final pulumi.Input<String> lifecycleState;
  /// Current value for the IORM objective.
  final pulumi.Input<String> objective;

  /// Creates a new [GetCloudVmClusterIormConfigCache].
  /// [dbPlans] List of IORM (I/O Resource Manager) database plans for the VM cluster. See `dbPlans` Block below.
  /// [lifecycleDetails] Additional information about the current lifecycle state of the IORM configuration.
  /// [lifecycleState] Current lifecycle state of the IORM configuration.
  /// [objective] Current value for the IORM objective.
  const GetCloudVmClusterIormConfigCache({
    required this.dbPlans,
    required this.lifecycleDetails,
    required this.lifecycleState,
    required this.objective,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbPlans': pulumi.Input.mapInputValue<List<GetCloudVmClusterIormConfigCacheDbPlan>, List<Map<String, dynamic>>>(dbPlans, (value) => pulumi.Input.encodeList<GetCloudVmClusterIormConfigCacheDbPlan, Map<String, dynamic>>(value, (value) => value.toMap())),
      'lifecycleDetails': lifecycleDetails,
      'lifecycleState': lifecycleState,
      'objective': objective,
    };
  }

  factory GetCloudVmClusterIormConfigCache.fromMap(Map<String, dynamic> map) {
    return GetCloudVmClusterIormConfigCache(
      dbPlans: pulumi.Input.fromValue(pulumi.Input.decodeList<GetCloudVmClusterIormConfigCacheDbPlan>(map['dbPlans']!, (value) => GetCloudVmClusterIormConfigCacheDbPlan.fromMap((value as Map).cast<String, dynamic>()))),
      lifecycleDetails: pulumi.Input.fromValue(map['lifecycleDetails'] as String),
      lifecycleState: pulumi.Input.fromValue(map['lifecycleState'] as String),
      objective: pulumi.Input.fromValue(map['objective'] as String),
    );
  }
}
