// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_enterprise_database_get_enterprise_database_args_doc}
/// Arguments for getEnterpriseDatabase.
/// {@endtemplate}
/// {@macro pulumi_redis_get_enterprise_database_get_enterprise_database_args_doc}
class const GetEnterpriseDatabaseArgs({
  /// The resource ID of Redis Enterprise Cluster which hosts the Redis Enterprise Database instance.
  required final pulumi.Input<String> clusterId,

  /// The name of the Redis Enterprise Database.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterId': clusterId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
