// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_redis_config_database_redis_config_args_doc}
/// The set of arguments for DatabaseRedisConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_redis_config_database_redis_config_args_doc}
class const DatabaseRedisConfigArgs({
  /// Determines default pub/sub channels' ACL for new users if an ACL is not supplied. When this option is not defined, `allchannels` is assumed to keep backward compatibility. This option doesn't affect Redis' `acl-pubsub-default` configuration. Supported values are: `allchannels` and `resetchannels`
  final pulumi.Input<String?>? aclChannelsDefault,

  /// The ID of the target Redis cluster.
  required final pulumi.Input<String> clusterId,

  /// The Redis IO thread count.
  final pulumi.Input<int?>? ioThreads,

  /// The LFU maxmemory policy counter decay time in minutes.
  final pulumi.Input<int?>? lfuDecayTime,

  /// The counter logarithm factor for volatile-lfu and allkeys-lfu maxmemory policies.
  final pulumi.Input<int?>? lfuLogFactor,

  /// A string specifying the desired eviction policy for the Redis cluster.Supported values are: `noeviction`, `allkeys-lru`, `allkeys-random`, `volatile-lru`, `volatile-random`, `volatile-ttl`
  final pulumi.Input<String?>? maxmemoryPolicy,

  /// The `notify-keyspace-events` option. Requires at least `K` or `E`.
  final pulumi.Input<String?>? notifyKeyspaceEvents,

  /// The number of Redis databases. Changing this will cause a restart of Redis service.
  final pulumi.Input<int?>? numberOfDatabases,

  /// When persistence is `rdb`, Redis does RDB dumps each 10 minutes if any key is changed. Also RDB dumps are done according to backup schedule for backup purposes. When persistence is `off`, no RDB dumps and backups are done, so data can be lost at any moment if service is restarted for any reason, or if service is powered off. Also service can't be forked.
  final pulumi.Input<String?>? persistence,

  /// The output buffer limit for pub/sub clients in MB. The value is the hard limit, the soft limit is 1/4 of the hard limit. When setting the limit, be mindful of the available memory in the selected service plan.
  final pulumi.Input<int?>? pubsubClientOutputBufferLimit,

  /// A boolean indicating whether to require SSL to access Redis.
  /// - When enabled, Redis accepts only SSL connections on port `25061`.
  /// - When disabled, port `25060` is opened for non-SSL connections, while port `25061` remains available for SSL connections.
  final pulumi.Input<bool?>? ssl,

  /// The Redis idle connection timeout in seconds.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclChannelsDefault': ?aclChannelsDefault,
      'clusterId': clusterId,
      'ioThreads': ?ioThreads,
      'lfuDecayTime': ?lfuDecayTime,
      'lfuLogFactor': ?lfuLogFactor,
      'maxmemoryPolicy': ?maxmemoryPolicy,
      'notifyKeyspaceEvents': ?notifyKeyspaceEvents,
      'numberOfDatabases': ?numberOfDatabases,
      'persistence': ?persistence,
      'pubsubClientOutputBufferLimit': ?pubsubClientOutputBufferLimit,
      'ssl': ?ssl,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclChannelsDefault: pulumi.decodeOptionalInput(
        map['aclChannelsDefault'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      ioThreads: pulumi.decodeOptionalInput(map['ioThreads'], pulumi.decodeInt),
      lfuDecayTime: pulumi.decodeOptionalInput(
        map['lfuDecayTime'],
        pulumi.decodeInt,
      ),
      lfuLogFactor: pulumi.decodeOptionalInput(
        map['lfuLogFactor'],
        pulumi.decodeInt,
      ),
      maxmemoryPolicy: pulumi.decodeOptionalInput(
        map['maxmemoryPolicy'],
        pulumi.decodeString,
      ),
      notifyKeyspaceEvents: pulumi.decodeOptionalInput(
        map['notifyKeyspaceEvents'],
        pulumi.decodeString,
      ),
      numberOfDatabases: pulumi.decodeOptionalInput(
        map['numberOfDatabases'],
        pulumi.decodeInt,
      ),
      persistence: pulumi.decodeOptionalInput(
        map['persistence'],
        pulumi.decodeString,
      ),
      pubsubClientOutputBufferLimit: pulumi.decodeOptionalInput(
        map['pubsubClientOutputBufferLimit'],
        pulumi.decodeInt,
      ),
      ssl: pulumi.decodeOptionalInput(map['ssl'], pulumi.decodeBool),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
