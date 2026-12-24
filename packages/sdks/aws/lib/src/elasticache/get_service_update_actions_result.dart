// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_update_actions_update_action.dart';

/// Result data returned by getServiceUpdateActions.
class const GetServiceUpdateActionsResult({
  /// ID of Cache Cluster this update action applies to.
  final String? cacheClusterId,
  final String? region,

  /// ID of Replication Group this update action applies to.
  final String? replicationGroupId,

  /// Availability of the update. One of `available`, `cancelled`, or `expired`.
  final List<String>? serviceUpdateStatuses,

  /// Set of Service Update Actions. Each element has the following attributes:
  final List<GetServiceUpdateActionsUpdateAction>? updateActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheClusterId': ?cacheClusterId,
      'region': ?region,
      'replicationGroupId': ?replicationGroupId,
      'serviceUpdateStatuses': ?serviceUpdateStatuses,
      'updateActions': ?switch (updateActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceUpdateActionsUpdateAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheClusterId: pulumi.decodeOptional(
        map['cacheClusterId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationGroupId: pulumi.decodeOptional(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
      serviceUpdateStatuses: pulumi.decodeOptional(
        map['serviceUpdateStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateActions: pulumi.decodeOptional(
        map['updateActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceUpdateActionsUpdateAction.fromMap,
        ),
      ),
    );
  }
}
