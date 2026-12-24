// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_update_response.dart';
import 'system_data_response.dart';
import 'update_run_status_response.dart';
import 'update_run_strategy_response.dart';

/// Result data returned by getUpdateRun.
class const GetUpdateRunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// If eTag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? eTag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The update to be applied to all clusters in the UpdateRun. The managedClusterUpdate can be modified until the run is started.
  final ManagedClusterUpdateResponse? managedClusterUpdate,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the UpdateRun resource.
  final String? provisioningState,

  /// The status of the UpdateRun.
  final UpdateRunStatusResponse? status,

  /// The strategy defines the order in which the clusters will be updated.
  /// If not set, all members will be updated sequentially. The UpdateRun status will show a single UpdateStage and a single UpdateGroup targeting all members.
  /// The strategy of the UpdateRun can be modified until the run is started.
  final UpdateRunStrategyResponse? strategy,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The resource id of the FleetUpdateStrategy resource to reference.
  ///
  /// When creating a new run, there are three ways to define a strategy for the run:
  /// 1. Define a new strategy in place: Set the "strategy" field.
  /// 2. Use an existing strategy: Set the "updateStrategyId" field. (since 2023-08-15-preview)
  /// 3. Use the default strategy to update all the members one by one: Leave both "updateStrategyId" and "strategy" unset. (since 2023-08-15-preview)
  ///
  /// Setting both "updateStrategyId" and "strategy" is invalid.
  ///
  /// UpdateRuns created by "updateStrategyId" snapshot the referenced UpdateStrategy at the time of creation and store it in the "strategy" field.
  /// Subsequent changes to the referenced FleetUpdateStrategy resource do not propagate.
  /// UpdateRunStrategy changes can be made directly on the "strategy" field before launching the UpdateRun.
  final String? updateStrategyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'id': ?id,
      'managedClusterUpdate': ?managedClusterUpdate?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status?.toMap(),
      'strategy': ?strategy?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updateStrategyId': ?updateStrategyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedClusterUpdate: pulumi.decodeNullableObject(
        map['managedClusterUpdate'],
        ManagedClusterUpdateResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        UpdateRunStatusResponse.fromMap,
      ),
      strategy: pulumi.decodeNullableObject(
        map['strategy'],
        UpdateRunStrategyResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateStrategyId: pulumi.decodeOptional(
        map['updateStrategyId'],
        pulumi.decodeString,
      ),
    );
  }
}
