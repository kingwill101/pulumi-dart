// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_sql_replica_configuration_sqladmin_v1beta4.dart';

/// Read-replica configuration for connecting to the primary instance.
class const ReplicaConfigurationSqladminV1beta4({
  /// Optional. Specifies if a SQL Server replica is a cascadable replica. A cascadable replica is a SQL Server cross region replica that supports replica(s) under it.
  final pulumi.Input<bool?>? cascadableReplica,

  /// Specifies if the replica is the failover target. If the field is set to `true` the replica will be designated as a failover replica. In case the primary instance fails, the replica instance will be promoted as the new primary instance. Only one replica can be specified as failover target, and the replica has to be in different zone with the primary instance.
  final pulumi.Input<bool?>? failoverTarget,

  /// This is always `sql#replicaConfiguration`.
  final pulumi.Input<String?>? kind,

  /// MySQL specific configuration when replicating from a MySQL on-premises primary instance. Replication configuration information such as the username, password, certificates, and keys are not stored in the instance metadata. The configuration information is used only to set up the replication connection and is stored by MySQL in a file named `master.info` in the data directory.
  final pulumi.Input<MySqlReplicaConfigurationSqladminV1beta4?>?
  mysqlReplicaConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cascadableReplica': ?cascadableReplica,
      'failoverTarget': ?failoverTarget,
      'kind': ?kind,
      'mysqlReplicaConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MySqlReplicaConfigurationSqladminV1beta4,
            Map<String, dynamic>
          >(mysqlReplicaConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cascadableReplica: pulumi.decodeOptionalInput(
        map['cascadableReplica'],
        pulumi.decodeBool,
      ),
      failoverTarget: pulumi.decodeOptionalInput(
        map['failoverTarget'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      mysqlReplicaConfiguration: pulumi.decodeOptionalObjectInput(
        map['mysqlReplicaConfiguration'],
        MySqlReplicaConfigurationSqladminV1beta4.fromMap,
      ),
    );
  }
}
