// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_mysql_config_database_mysql_config_args_doc}
/// The set of arguments for DatabaseMysqlConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_mysql_config_database_mysql_config_args_doc}
class const DatabaseMysqlConfigArgs({
  /// The hour of day (in UTC) when backup for the service starts. New backup only starts if previous backup has already completed.
  final pulumi.Input<int?>? backupHour,

  /// The minute of the backup hour when backup for the service starts. New backup only starts if previous backup has already completed.
  final pulumi.Input<int?>? backupMinute,

  /// The minimum amount of time, in seconds, to keep binlog entries before deletion. This may be extended for services that require binlog entries for longer than the default, for example if using the MySQL Debezium Kafka connector.
  final pulumi.Input<int?>? binlogRetentionPeriod,

  /// The ID of the target MySQL cluster.
  required final pulumi.Input<String> clusterId,

  /// The number of seconds that the mysqld server waits for a connect packet before responding with bad handshake.
  final pulumi.Input<int?>? connectTimeout,

  /// Default server time zone, in the form of an offset from UTC (from -12:00 to +12:00), a time zone name (EST), or `SYSTEM` to use the MySQL server default.
  final pulumi.Input<String?>? defaultTimeZone,

  /// The maximum permitted result length, in bytes, for the `GROUP_CONCAT()` function.
  final pulumi.Input<int?>? groupConcatMaxLen,

  /// The time, in seconds, before cached statistics expire.
  final pulumi.Input<int?>? informationSchemaStatsExpiry,

  /// The minimum length of words that an InnoDB FULLTEXT index stores.
  final pulumi.Input<int?>? innodbFtMinTokenSize,

  /// The InnoDB FULLTEXT index stopword list for all InnoDB tables.
  final pulumi.Input<String?>? innodbFtServerStopwordTable,

  /// The time, in seconds, that an InnoDB transaction waits for a row lock. before giving up.
  final pulumi.Input<int?>? innodbLockWaitTimeout,

  /// The size of the buffer, in bytes, that InnoDB uses to write to the log files. on disk.
  final pulumi.Input<int?>? innodbLogBufferSize,

  /// The upper limit, in bytes, of the size of the temporary log files used during online DDL operations for InnoDB tables.
  final pulumi.Input<int?>? innodbOnlineAlterLogMaxSize,

  /// When enabled, records information about all deadlocks in InnoDB user transactions in the error log. Disabled by default.
  final pulumi.Input<bool?>? innodbPrintAllDeadlocks,

  /// When enabled, transaction timeouts cause InnoDB to abort and roll back the entire transaction.
  final pulumi.Input<bool?>? innodbRollbackOnTimeout,

  /// The time, in seconds, the server waits for activity on an interactive. connection before closing it.
  final pulumi.Input<int?>? interactiveTimeout,

  /// The storage engine for in-memory internal temporary tables. Supported values are: `TempTable`, `MEMORY`.
  final pulumi.Input<String?>? internalTmpMemStorageEngine,

  /// The time, in seconds, for a query to take to execute before being captured by `slowQueryLog`. `0` logs all queries. Default is `10` seconds.
  final pulumi.Input<double?>? longQueryTime,

  /// The size of the largest message, in bytes, that can be received by the server. Default is `67108864` (64M).
  final pulumi.Input<int?>? maxAllowedPacket,

  /// The maximum size, in bytes, of internal in-memory tables. Also set `tmpTableSize`. Default is `16777216` (16M)
  final pulumi.Input<int?>? maxHeapTableSize,

  /// The time, in seconds, to wait for more data from an existing connection. aborting the read.
  final pulumi.Input<int?>? netReadTimeout,

  /// The number of seconds to wait for a block to be written to a connection before aborting the write.
  final pulumi.Input<int?>? netWriteTimeout,

  /// When enabled, captures slow queries. When disabled, also truncates the mysql.slow_log table. Default is false.
  final pulumi.Input<bool?>? slowQueryLog,

  /// The sort buffer size, in bytes, for `ORDER BY` optimization. Default is `262144`. (256K).
  final pulumi.Input<int?>? sortBufferSize,

  /// Global SQL mode. If empty, uses MySQL server defaults. Must only include uppercase alphabetic characters, underscores, and commas.
  final pulumi.Input<String?>? sqlMode,

  /// Require primary key to be defined for new tables or old tables modified with ALTER TABLE and fail if missing. It is recommended to always have primary keys because various functionality may break if any large table is missing them.
  final pulumi.Input<bool?>? sqlRequirePrimaryKey,

  /// The maximum size, in bytes, of internal in-memory tables. Also set `maxHeapTableSize`. Default is `16777216` (16M).
  final pulumi.Input<int?>? tmpTableSize,

  /// The number of seconds the server waits for activity on a noninteractive connection before closing it.
  final pulumi.Input<int?>? waitTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupHour': ?backupHour,
      'backupMinute': ?backupMinute,
      'binlogRetentionPeriod': ?binlogRetentionPeriod,
      'clusterId': clusterId,
      'connectTimeout': ?connectTimeout,
      'defaultTimeZone': ?defaultTimeZone,
      'groupConcatMaxLen': ?groupConcatMaxLen,
      'informationSchemaStatsExpiry': ?informationSchemaStatsExpiry,
      'innodbFtMinTokenSize': ?innodbFtMinTokenSize,
      'innodbFtServerStopwordTable': ?innodbFtServerStopwordTable,
      'innodbLockWaitTimeout': ?innodbLockWaitTimeout,
      'innodbLogBufferSize': ?innodbLogBufferSize,
      'innodbOnlineAlterLogMaxSize': ?innodbOnlineAlterLogMaxSize,
      'innodbPrintAllDeadlocks': ?innodbPrintAllDeadlocks,
      'innodbRollbackOnTimeout': ?innodbRollbackOnTimeout,
      'interactiveTimeout': ?interactiveTimeout,
      'internalTmpMemStorageEngine': ?internalTmpMemStorageEngine,
      'longQueryTime': ?longQueryTime,
      'maxAllowedPacket': ?maxAllowedPacket,
      'maxHeapTableSize': ?maxHeapTableSize,
      'netReadTimeout': ?netReadTimeout,
      'netWriteTimeout': ?netWriteTimeout,
      'slowQueryLog': ?slowQueryLog,
      'sortBufferSize': ?sortBufferSize,
      'sqlMode': ?sqlMode,
      'sqlRequirePrimaryKey': ?sqlRequirePrimaryKey,
      'tmpTableSize': ?tmpTableSize,
      'waitTimeout': ?waitTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupHour: pulumi.decodeOptionalInput(
        map['backupHour'],
        pulumi.decodeInt,
      ),
      backupMinute: pulumi.decodeOptionalInput(
        map['backupMinute'],
        pulumi.decodeInt,
      ),
      binlogRetentionPeriod: pulumi.decodeOptionalInput(
        map['binlogRetentionPeriod'],
        pulumi.decodeInt,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      connectTimeout: pulumi.decodeOptionalInput(
        map['connectTimeout'],
        pulumi.decodeInt,
      ),
      defaultTimeZone: pulumi.decodeOptionalInput(
        map['defaultTimeZone'],
        pulumi.decodeString,
      ),
      groupConcatMaxLen: pulumi.decodeOptionalInput(
        map['groupConcatMaxLen'],
        pulumi.decodeInt,
      ),
      informationSchemaStatsExpiry: pulumi.decodeOptionalInput(
        map['informationSchemaStatsExpiry'],
        pulumi.decodeInt,
      ),
      innodbFtMinTokenSize: pulumi.decodeOptionalInput(
        map['innodbFtMinTokenSize'],
        pulumi.decodeInt,
      ),
      innodbFtServerStopwordTable: pulumi.decodeOptionalInput(
        map['innodbFtServerStopwordTable'],
        pulumi.decodeString,
      ),
      innodbLockWaitTimeout: pulumi.decodeOptionalInput(
        map['innodbLockWaitTimeout'],
        pulumi.decodeInt,
      ),
      innodbLogBufferSize: pulumi.decodeOptionalInput(
        map['innodbLogBufferSize'],
        pulumi.decodeInt,
      ),
      innodbOnlineAlterLogMaxSize: pulumi.decodeOptionalInput(
        map['innodbOnlineAlterLogMaxSize'],
        pulumi.decodeInt,
      ),
      innodbPrintAllDeadlocks: pulumi.decodeOptionalInput(
        map['innodbPrintAllDeadlocks'],
        pulumi.decodeBool,
      ),
      innodbRollbackOnTimeout: pulumi.decodeOptionalInput(
        map['innodbRollbackOnTimeout'],
        pulumi.decodeBool,
      ),
      interactiveTimeout: pulumi.decodeOptionalInput(
        map['interactiveTimeout'],
        pulumi.decodeInt,
      ),
      internalTmpMemStorageEngine: pulumi.decodeOptionalInput(
        map['internalTmpMemStorageEngine'],
        pulumi.decodeString,
      ),
      longQueryTime: pulumi.decodeOptionalInput(
        map['longQueryTime'],
        pulumi.decodeNumber,
      ),
      maxAllowedPacket: pulumi.decodeOptionalInput(
        map['maxAllowedPacket'],
        pulumi.decodeInt,
      ),
      maxHeapTableSize: pulumi.decodeOptionalInput(
        map['maxHeapTableSize'],
        pulumi.decodeInt,
      ),
      netReadTimeout: pulumi.decodeOptionalInput(
        map['netReadTimeout'],
        pulumi.decodeInt,
      ),
      netWriteTimeout: pulumi.decodeOptionalInput(
        map['netWriteTimeout'],
        pulumi.decodeInt,
      ),
      slowQueryLog: pulumi.decodeOptionalInput(
        map['slowQueryLog'],
        pulumi.decodeBool,
      ),
      sortBufferSize: pulumi.decodeOptionalInput(
        map['sortBufferSize'],
        pulumi.decodeInt,
      ),
      sqlMode: pulumi.decodeOptionalInput(map['sqlMode'], pulumi.decodeString),
      sqlRequirePrimaryKey: pulumi.decodeOptionalInput(
        map['sqlRequirePrimaryKey'],
        pulumi.decodeBool,
      ),
      tmpTableSize: pulumi.decodeOptionalInput(
        map['tmpTableSize'],
        pulumi.decodeInt,
      ),
      waitTimeout: pulumi.decodeOptionalInput(
        map['waitTimeout'],
        pulumi.decodeInt,
      ),
    );
  }
}
