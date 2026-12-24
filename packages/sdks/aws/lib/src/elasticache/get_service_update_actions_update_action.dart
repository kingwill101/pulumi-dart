// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceUpdateActionsUpdateAction({
  /// ID of Cache Cluster to list updates for. If neither `cacheClusterId` nor `replicationGroupId` are specified, all service update actions will be listed.
  required final pulumi.Input<String> cacheClusterId,

  /// Engine this update applies to.
  required final pulumi.Input<String> engine,

  /// Estimated duration of update.
  required final pulumi.Input<String> estimatedUpdateTime,

  /// Date the update should be applied by.
  required final pulumi.Input<String> recommendedApplyByDate,

  /// Date the update was released.
  required final pulumi.Input<String> releaseDate,

  /// ID of Replication Group to list updates for. If neither `replicationGroupId` nor `cacheClusterId` are specified, all service update actions will be listed.
  required final pulumi.Input<String> replicationGroupId,

  /// Name of the update.
  required final pulumi.Input<String> serviceUpdateName,

  /// Severity of the update. One of `critical`, `important`, `medium`, or `low`.
  required final pulumi.Input<String> serviceUpdateSeverity,

  /// Service update statuses to include in list. Valid values are `available`, `cancelled`, and `expired`. If no value is specified, service updates in all statuses will be listed.
  required final pulumi.Input<String> serviceUpdateStatus,

  /// Type of the update.
  required final pulumi.Input<String> serviceUpdateType,

  /// Status of the update action.
  required final pulumi.Input<String> updateActionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheClusterId': cacheClusterId,
      'engine': engine,
      'estimatedUpdateTime': estimatedUpdateTime,
      'recommendedApplyByDate': recommendedApplyByDate,
      'releaseDate': releaseDate,
      'replicationGroupId': replicationGroupId,
      'serviceUpdateName': serviceUpdateName,
      'serviceUpdateSeverity': serviceUpdateSeverity,
      'serviceUpdateStatus': serviceUpdateStatus,
      'serviceUpdateType': serviceUpdateType,
      'updateActionStatus': updateActionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheClusterId: pulumi.decodeInput(
        map['cacheClusterId'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      estimatedUpdateTime: pulumi.decodeInput(
        map['estimatedUpdateTime'],
        pulumi.decodeString,
      ),
      recommendedApplyByDate: pulumi.decodeInput(
        map['recommendedApplyByDate'],
        pulumi.decodeString,
      ),
      releaseDate: pulumi.decodeInput(map['releaseDate'], pulumi.decodeString),
      replicationGroupId: pulumi.decodeInput(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
      serviceUpdateName: pulumi.decodeInput(
        map['serviceUpdateName'],
        pulumi.decodeString,
      ),
      serviceUpdateSeverity: pulumi.decodeInput(
        map['serviceUpdateSeverity'],
        pulumi.decodeString,
      ),
      serviceUpdateStatus: pulumi.decodeInput(
        map['serviceUpdateStatus'],
        pulumi.decodeString,
      ),
      serviceUpdateType: pulumi.decodeInput(
        map['serviceUpdateType'],
        pulumi.decodeString,
      ),
      updateActionStatus: pulumi.decodeInput(
        map['updateActionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
