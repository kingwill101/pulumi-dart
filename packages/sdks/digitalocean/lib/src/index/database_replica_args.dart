// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_replica_database_replica_args_doc}
/// The set of arguments for DatabaseReplica.
/// {@endtemplate}
/// {@macro pulumi_index_database_replica_database_replica_args_doc}
class const DatabaseReplicaArgs({
  /// The ID of the original source database cluster.
  required final pulumi.Input<String> clusterId,

  /// The name for the database replica.
  final pulumi.Input<String?>? name,

  /// The ID of the VPC where the database replica will be located.
  final pulumi.Input<String?>? privateNetworkUuid,

  /// DigitalOcean region where the replica will reside.
  final pulumi.Input<dynamic>? region,

  /// Database Droplet size associated with the replica (ex. `db-s-1vcpu-1gb`). Note that when resizing an existing replica, its size can only be increased. Decreasing its size is not supported.
  final pulumi.Input<dynamic>? size,

  /// When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials,
  final pulumi.Input<String?>? storageSizeMib,

  /// A list of tag names to be applied to the database replica.
  final pulumi.Input<List<String>?>? tags,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateNetworkUuid: pulumi.decodeOptionalInput(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      size: pulumi.decodeOptionalInput(map['size'], (value) => value),
      skipCredentials: pulumi.decodeOptionalInput(
        map['skipCredentials'],
        pulumi.decodeBool,
      ),
      storageSizeMib: pulumi.decodeOptionalInput(
        map['storageSizeMib'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
