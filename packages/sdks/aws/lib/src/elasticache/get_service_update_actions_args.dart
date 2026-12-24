// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticache_get_service_update_actions_get_service_update_actions_args_doc}
/// Arguments for getServiceUpdateActions.
/// {@endtemplate}
/// {@macro pulumi_elasticache_get_service_update_actions_get_service_update_actions_args_doc}
class const GetServiceUpdateActionsArgs({
  /// ID of Cache Cluster to list updates for. If neither `cacheClusterId` nor `replicationGroupId` are specified, all service update actions will be listed.
  final pulumi.Input<String?>? cacheClusterId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of Replication Group to list updates for. If neither `replicationGroupId` nor `cacheClusterId` are specified, all service update actions will be listed.
  final pulumi.Input<String?>? replicationGroupId,

  /// Service update statuses to include in list. Valid values are `available`, `cancelled`, and `expired`. If no value is specified, service updates in all statuses will be listed.
  final pulumi.Input<List<String>?>? serviceUpdateStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheClusterId': ?cacheClusterId,
      'region': ?region,
      'replicationGroupId': ?replicationGroupId,
      'serviceUpdateStatuses': ?serviceUpdateStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheClusterId: pulumi.decodeOptionalInput(
        map['cacheClusterId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationGroupId: pulumi.decodeOptionalInput(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
      serviceUpdateStatuses: pulumi.decodeOptionalInput(
        map['serviceUpdateStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
