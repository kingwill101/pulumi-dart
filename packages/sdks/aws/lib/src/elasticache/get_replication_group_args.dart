// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticache_get_replication_group_get_replication_group_args_doc}
/// Arguments for getReplicationGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticache_get_replication_group_get_replication_group_args_doc}
class const GetReplicationGroupArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier for the replication group.
  required final pulumi.Input<String> replicationGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'replicationGroupId': replicationGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationGroupId: pulumi.decodeInput(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
