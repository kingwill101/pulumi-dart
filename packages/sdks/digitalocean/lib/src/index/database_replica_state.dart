// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseReplica resources.
class const DatabaseReplicaState({
  /// The ID of the original source database cluster.
  final pulumi.Input<String?>? clusterId,

  /// Name of the replica's default database.
  final pulumi.Input<String?>? database,

  /// Database replica's hostname.
  final pulumi.Input<String?>? host,

  /// The name for the database replica.
  final pulumi.Input<String?>? name,

  /// Password for the replica's default user.
  final pulumi.Input<String?>? password,

  /// Network port that the database replica is listening on.
  final pulumi.Input<int?>? port,

  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateHost,

  /// The ID of the VPC where the database replica will be located.
  final pulumi.Input<String?>? privateNetworkUuid,

  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateUri,

  /// DigitalOcean region where the replica will reside.
  final pulumi.Input<dynamic>? region,

  /// Database Droplet size associated with the replica (ex. `db-s-1vcpu-1gb`). Note that when resizing an existing replica, its size can only be increased. Decreasing its size is not supported.
  final pulumi.Input<dynamic>? size,

  /// When `true`, `password`, `uri`, and `privateUri` are not stored in state. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials,
  final pulumi.Input<String?>? storageSizeMib,

  /// A list of tag names to be applied to the database replica.
  final pulumi.Input<List<String>?>? tags,

  /// The full URI for connecting to the database replica.
  final pulumi.Input<String?>? uri,

  /// Username for the replica's default user.
  final pulumi.Input<String?>? user,

  /// The UUID of the database replica. The uuid can be used to reference the database replica as the target database cluster in other resources. See example  "Create firewall rule for database replica" above.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'database': ?database,
      'host': ?host,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'privateHost': ?privateHost,
      'privateNetworkUuid': ?privateNetworkUuid,
      'privateUri': ?privateUri,
      'region': ?region,
      'size': ?size,
      'skipCredentials': ?skipCredentials,
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
      'uri': ?uri,
      'user': ?user,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateHost: pulumi.decodeOptionalInput(
        map['privateHost'],
        pulumi.decodeString,
      ),
      privateNetworkUuid: pulumi.decodeOptionalInput(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      privateUri: pulumi.decodeOptionalInput(
        map['privateUri'],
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
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
