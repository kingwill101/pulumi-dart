// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_replica_database_replica_args_doc}
/// The set of arguments for DatabaseReplica.
/// {@endtemplate}
/// {@macro pulumi_index_database_replica_database_replica_args_doc}
class DatabaseReplicaArgs {
  /// The ID of the original source database cluster.
  final pulumi.Input<String> clusterId;
  /// The name for the database replica.
  final pulumi.Input<String?>? name;
  /// The ID of the VPC where the database replica will be located.
  final pulumi.Input<String?>? privateNetworkUuid;
  /// DigitalOcean region where the replica will reside.
  final pulumi.Input<dynamic>? region;
  /// Database Droplet size associated with the replica (ex. `db-s-1vcpu-1gb`). Note that when resizing an existing replica, its size can only be increased. Decreasing its size is not supported.
  final pulumi.Input<dynamic>? size;
  /// When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials;
  final pulumi.Input<String?>? storageSizeMib;
  /// A list of tag names to be applied to the database replica.
  final pulumi.Input<List<String>?>? tags;

  /// Creates a new [DatabaseReplicaArgs].
  /// [clusterId] The ID of the original source database cluster.
  /// [name] The name for the database replica.
  /// [privateNetworkUuid] The ID of the VPC where the database replica will be located.
  /// [region] DigitalOcean region where the replica will reside.
  /// [size] Database Droplet size associated with the replica (ex. `db-s-1vcpu-1gb`). Note that when resizing an existing replica, its size can only be increased. Decreasing its size is not supported.
  /// [skipCredentials] When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  /// [storageSizeMib] Optional.
  /// [tags] A list of tag names to be applied to the database replica.
  const DatabaseReplicaArgs({
    required this.clusterId,
    this.name,
    this.privateNetworkUuid,
    this.region,
    this.size,
    this.skipCredentials,
    this.storageSizeMib,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'name': ?name,
      'privateNetworkUuid': ?privateNetworkUuid,
      'region': ?region,
      'size': ?size,
      'skipCredentials': ?skipCredentials,
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
    };
  }

  factory DatabaseReplicaArgs.fromMap(Map<String, dynamic> map) {
    return DatabaseReplicaArgs(
      clusterId: pulumi.Input.fromValue(map['clusterId'] as String),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      privateNetworkUuid: (() { final guardedValue = map['privateNetworkUuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue); })(),
      size: (() { final guardedValue = map['size']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue); })(),
      skipCredentials: (() { final guardedValue = map['skipCredentials']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      storageSizeMib: (() { final guardedValue = map['storageSizeMib']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
    );
  }
}
