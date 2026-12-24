// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_opensearch_config_database_opensearch_config_args_doc}
/// The set of arguments for DatabaseOpensearchConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_opensearch_config_database_opensearch_config_args_doc}
class const DatabaseOpensearchConfigArgs({
  /// Specifices whether to allow automatic creation of indices. Default: `true`
  final pulumi.Input<bool?>? actionAutoCreateIndexEnabled,

  /// Specifies whether to require explicit index names when deleting indices.
  final pulumi.Input<bool?>? actionDestructiveRequiresName,

  /// The ID of the target Opensearch cluster.
  required final pulumi.Input<String> clusterId,

  /// Maximum number of shards allowed per data node.
  final pulumi.Input<int?>? clusterMaxShardsPerNode,

  /// Maximum concurrent incoming/outgoing shard recoveries (normally replicas) are allowed to happen per node. Default: `2`
  final pulumi.Input<int?>? clusterRoutingAllocationNodeConcurrentRecoveries,

  /// Specifies whether to allow security audit logging. Default: `false`
  final pulumi.Input<bool?>? enableSecurityAudit,

  /// Maximum content length for HTTP requests to the OpenSearch HTTP API, in bytes. Default: `100000000`
  final pulumi.Input<int?>? httpMaxContentLengthBytes,

  /// Maximum size of allowed headers, in bytes. Default: `8192`
  final pulumi.Input<int?>? httpMaxHeaderSizeBytes,

  /// Maximum length of an HTTP URL, in bytes. Default: `4096`
  final pulumi.Input<int?>? httpMaxInitialLineLengthBytes,

  /// Maximum amount of heap memory used for field data cache, expressed as a percentage. Decreasing the value too much will increase overhead of loading field data. Increasing the value too much will decrease amount of heap available for other operations.
  final pulumi.Input<int?>? indicesFielddataCacheSizePercentage,

  /// Total amount of heap used for indexing buffer before writing segments to disk, expressed as a percentage. Too low value will slow down indexing; too high value will increase indexing performance but causes performance issues for query performance. Default: `10`
  final pulumi.Input<int?>? indicesMemoryIndexBufferSizePercentage,

  /// Maximum amount of heap used for indexing buffer before writing segments to disk, in mb. Works in conjunction with indices_memory_index_buffer_size_percentage, each being enforced. The default is unbounded.
  final pulumi.Input<int?>? indicesMemoryMaxIndexBufferSizeMb,

  /// Minimum amount of heap used for indexing buffer before writing segments to disk, in mb. Works in conjunction with indices_memory_index_buffer_size_percentage, each being enforced. Default: `48`
  final pulumi.Input<int?>? indicesMemoryMinIndexBufferSizeMb,

  /// Maximum amount of heap used for query cache. Too low value will decrease query performance and increase performance for other operations; too high value will cause issues with other functionality. Default: `10`
  final pulumi.Input<int?>? indicesQueriesCacheSizePercentage,

  /// Maximum number of clauses Lucene BooleanQuery can have. Only increase it if necessary, as it may cause performance issues. Default: `1024`
  final pulumi.Input<int?>? indicesQueryBoolMaxClauseCount,

  /// Maximum number of file chunks sent in parallel for each recovery. Default: `2`
  final pulumi.Input<int?>? indicesRecoveryMaxConcurrentFileChunks,

  /// Limits total inbound and outbound recovery traffic for each node, expressed in mb per second. Applies to both peer recoveries as well as snapshot recoveries (i.e., restores from a snapshot). Default: `40`
  final pulumi.Input<int?>? indicesRecoveryMaxMbPerSec,

  /// Specifies whether ISM is enabled or not. Default: `true`
  final pulumi.Input<bool?>? ismEnabled,

  /// Specifies whether audit history is enabled or not. The logs from ISM are automatically indexed to a logs document. Default: `true`
  final pulumi.Input<bool?>? ismHistoryEnabled,

  /// Maximum age before rolling over the audit history index, in hours. Default: `24`
  final pulumi.Input<int?>? ismHistoryMaxAgeHours,

  /// Maximum number of documents before rolling over the audit history index. Default: `2500000`
  final pulumi.Input<int?>? ismHistoryMaxDocs,

  /// The time between rollover checks for the audit history index, in hours. Default: `8`
  final pulumi.Input<int?>? ismHistoryRolloverCheckPeriodHours,

  /// Length of time long audit history indices are kept, in days. Default: `30`
  final pulumi.Input<int?>? ismHistoryRolloverRetentionPeriodDays,

  /// Compatibility mode sets OpenSearch to report its version as 7.10 so clients continue to work. Default: `false`
  final pulumi.Input<bool?>? overrideMainResponseVersion,

  /// Enable or disable filtering of alerting by backend roles. Default: `false`
  final pulumi.Input<bool?>? pluginsAlertingFilterByBackendRolesEnabled,

  /// Allowlist of remote IP addresses for reindexing. Changing this value will cause all OpenSearch instances to restart.
  final pulumi.Input<List<String>?>? reindexRemoteWhitelists,

  /// Limits the number of inline script compilations within a period of time. Default is `use-context`
  final pulumi.Input<String?>? scriptMaxCompilationsRate,

  /// Maximum number of aggregation buckets allowed in a single response. Default: `10000`
  final pulumi.Input<int?>? searchMaxBuckets,

  /// Size of queue for operations in the analyze thread pool.
  final pulumi.Input<int?>? threadPoolAnalyzeQueueSize,

  /// Number of workers in the analyze operation thread pool. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolAnalyzeSize,

  /// Number of workers in the force merge operation thread pool. This pool is used for forcing a merge between shards of one or more indices. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolForceMergeSize,

  /// Size of queue for operations in the get thread pool.
  final pulumi.Input<int?>? threadPoolGetQueueSize,

  /// Number of workers in the get operation thread pool. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolGetSize,

  /// Size of queue for operations in the search thread pool.
  final pulumi.Input<int?>? threadPoolSearchQueueSize,

  /// Number of workers in the search operation thread pool. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolSearchSize,

  /// Size of queue for operations in the search throttled thread pool.
  final pulumi.Input<int?>? threadPoolSearchThrottledQueueSize,

  /// Number of workers in the search throttled operation thread pool. This pool is used for searching frozen indices. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolSearchThrottledSize,

  /// Size of queue for operations in the write thread pool.
  final pulumi.Input<int?>? threadPoolWriteQueueSize,

  /// Number of workers in the write operation thread pool. Do note this may have maximum value depending on CPU count - value is automatically lowered if set to higher than maximum value.
  final pulumi.Input<int?>? threadPoolWriteSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionAutoCreateIndexEnabled': ?actionAutoCreateIndexEnabled,
      'actionDestructiveRequiresName': ?actionDestructiveRequiresName,
      'clusterId': clusterId,
      'clusterMaxShardsPerNode': ?clusterMaxShardsPerNode,
      'clusterRoutingAllocationNodeConcurrentRecoveries':
          ?clusterRoutingAllocationNodeConcurrentRecoveries,
      'enableSecurityAudit': ?enableSecurityAudit,
      'httpMaxContentLengthBytes': ?httpMaxContentLengthBytes,
      'httpMaxHeaderSizeBytes': ?httpMaxHeaderSizeBytes,
      'httpMaxInitialLineLengthBytes': ?httpMaxInitialLineLengthBytes,
      'indicesFielddataCacheSizePercentage':
          ?indicesFielddataCacheSizePercentage,
      'indicesMemoryIndexBufferSizePercentage':
          ?indicesMemoryIndexBufferSizePercentage,
      'indicesMemoryMaxIndexBufferSizeMb': ?indicesMemoryMaxIndexBufferSizeMb,
      'indicesMemoryMinIndexBufferSizeMb': ?indicesMemoryMinIndexBufferSizeMb,
      'indicesQueriesCacheSizePercentage': ?indicesQueriesCacheSizePercentage,
      'indicesQueryBoolMaxClauseCount': ?indicesQueryBoolMaxClauseCount,
      'indicesRecoveryMaxConcurrentFileChunks':
          ?indicesRecoveryMaxConcurrentFileChunks,
      'indicesRecoveryMaxMbPerSec': ?indicesRecoveryMaxMbPerSec,
      'ismEnabled': ?ismEnabled,
      'ismHistoryEnabled': ?ismHistoryEnabled,
      'ismHistoryMaxAgeHours': ?ismHistoryMaxAgeHours,
      'ismHistoryMaxDocs': ?ismHistoryMaxDocs,
      'ismHistoryRolloverCheckPeriodHours': ?ismHistoryRolloverCheckPeriodHours,
      'ismHistoryRolloverRetentionPeriodDays':
          ?ismHistoryRolloverRetentionPeriodDays,
      'overrideMainResponseVersion': ?overrideMainResponseVersion,
      'pluginsAlertingFilterByBackendRolesEnabled':
          ?pluginsAlertingFilterByBackendRolesEnabled,
      'reindexRemoteWhitelists': ?reindexRemoteWhitelists,
      'scriptMaxCompilationsRate': ?scriptMaxCompilationsRate,
      'searchMaxBuckets': ?searchMaxBuckets,
      'threadPoolAnalyzeQueueSize': ?threadPoolAnalyzeQueueSize,
      'threadPoolAnalyzeSize': ?threadPoolAnalyzeSize,
      'threadPoolForceMergeSize': ?threadPoolForceMergeSize,
      'threadPoolGetQueueSize': ?threadPoolGetQueueSize,
      'threadPoolGetSize': ?threadPoolGetSize,
      'threadPoolSearchQueueSize': ?threadPoolSearchQueueSize,
      'threadPoolSearchSize': ?threadPoolSearchSize,
      'threadPoolSearchThrottledQueueSize': ?threadPoolSearchThrottledQueueSize,
      'threadPoolSearchThrottledSize': ?threadPoolSearchThrottledSize,
      'threadPoolWriteQueueSize': ?threadPoolWriteQueueSize,
      'threadPoolWriteSize': ?threadPoolWriteSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionAutoCreateIndexEnabled: pulumi.decodeOptionalInput(
        map['actionAutoCreateIndexEnabled'],
        pulumi.decodeBool,
      ),
      actionDestructiveRequiresName: pulumi.decodeOptionalInput(
        map['actionDestructiveRequiresName'],
        pulumi.decodeBool,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      clusterMaxShardsPerNode: pulumi.decodeOptionalInput(
        map['clusterMaxShardsPerNode'],
        pulumi.decodeInt,
      ),
      clusterRoutingAllocationNodeConcurrentRecoveries: pulumi
          .decodeOptionalInput(
            map['clusterRoutingAllocationNodeConcurrentRecoveries'],
            pulumi.decodeInt,
          ),
      enableSecurityAudit: pulumi.decodeOptionalInput(
        map['enableSecurityAudit'],
        pulumi.decodeBool,
      ),
      httpMaxContentLengthBytes: pulumi.decodeOptionalInput(
        map['httpMaxContentLengthBytes'],
        pulumi.decodeInt,
      ),
      httpMaxHeaderSizeBytes: pulumi.decodeOptionalInput(
        map['httpMaxHeaderSizeBytes'],
        pulumi.decodeInt,
      ),
      httpMaxInitialLineLengthBytes: pulumi.decodeOptionalInput(
        map['httpMaxInitialLineLengthBytes'],
        pulumi.decodeInt,
      ),
      indicesFielddataCacheSizePercentage: pulumi.decodeOptionalInput(
        map['indicesFielddataCacheSizePercentage'],
        pulumi.decodeInt,
      ),
      indicesMemoryIndexBufferSizePercentage: pulumi.decodeOptionalInput(
        map['indicesMemoryIndexBufferSizePercentage'],
        pulumi.decodeInt,
      ),
      indicesMemoryMaxIndexBufferSizeMb: pulumi.decodeOptionalInput(
        map['indicesMemoryMaxIndexBufferSizeMb'],
        pulumi.decodeInt,
      ),
      indicesMemoryMinIndexBufferSizeMb: pulumi.decodeOptionalInput(
        map['indicesMemoryMinIndexBufferSizeMb'],
        pulumi.decodeInt,
      ),
      indicesQueriesCacheSizePercentage: pulumi.decodeOptionalInput(
        map['indicesQueriesCacheSizePercentage'],
        pulumi.decodeInt,
      ),
      indicesQueryBoolMaxClauseCount: pulumi.decodeOptionalInput(
        map['indicesQueryBoolMaxClauseCount'],
        pulumi.decodeInt,
      ),
      indicesRecoveryMaxConcurrentFileChunks: pulumi.decodeOptionalInput(
        map['indicesRecoveryMaxConcurrentFileChunks'],
        pulumi.decodeInt,
      ),
      indicesRecoveryMaxMbPerSec: pulumi.decodeOptionalInput(
        map['indicesRecoveryMaxMbPerSec'],
        pulumi.decodeInt,
      ),
      ismEnabled: pulumi.decodeOptionalInput(
        map['ismEnabled'],
        pulumi.decodeBool,
      ),
      ismHistoryEnabled: pulumi.decodeOptionalInput(
        map['ismHistoryEnabled'],
        pulumi.decodeBool,
      ),
      ismHistoryMaxAgeHours: pulumi.decodeOptionalInput(
        map['ismHistoryMaxAgeHours'],
        pulumi.decodeInt,
      ),
      ismHistoryMaxDocs: pulumi.decodeOptionalInput(
        map['ismHistoryMaxDocs'],
        pulumi.decodeInt,
      ),
      ismHistoryRolloverCheckPeriodHours: pulumi.decodeOptionalInput(
        map['ismHistoryRolloverCheckPeriodHours'],
        pulumi.decodeInt,
      ),
      ismHistoryRolloverRetentionPeriodDays: pulumi.decodeOptionalInput(
        map['ismHistoryRolloverRetentionPeriodDays'],
        pulumi.decodeInt,
      ),
      overrideMainResponseVersion: pulumi.decodeOptionalInput(
        map['overrideMainResponseVersion'],
        pulumi.decodeBool,
      ),
      pluginsAlertingFilterByBackendRolesEnabled: pulumi.decodeOptionalInput(
        map['pluginsAlertingFilterByBackendRolesEnabled'],
        pulumi.decodeBool,
      ),
      reindexRemoteWhitelists: pulumi.decodeOptionalInput(
        map['reindexRemoteWhitelists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scriptMaxCompilationsRate: pulumi.decodeOptionalInput(
        map['scriptMaxCompilationsRate'],
        pulumi.decodeString,
      ),
      searchMaxBuckets: pulumi.decodeOptionalInput(
        map['searchMaxBuckets'],
        pulumi.decodeInt,
      ),
      threadPoolAnalyzeQueueSize: pulumi.decodeOptionalInput(
        map['threadPoolAnalyzeQueueSize'],
        pulumi.decodeInt,
      ),
      threadPoolAnalyzeSize: pulumi.decodeOptionalInput(
        map['threadPoolAnalyzeSize'],
        pulumi.decodeInt,
      ),
      threadPoolForceMergeSize: pulumi.decodeOptionalInput(
        map['threadPoolForceMergeSize'],
        pulumi.decodeInt,
      ),
      threadPoolGetQueueSize: pulumi.decodeOptionalInput(
        map['threadPoolGetQueueSize'],
        pulumi.decodeInt,
      ),
      threadPoolGetSize: pulumi.decodeOptionalInput(
        map['threadPoolGetSize'],
        pulumi.decodeInt,
      ),
      threadPoolSearchQueueSize: pulumi.decodeOptionalInput(
        map['threadPoolSearchQueueSize'],
        pulumi.decodeInt,
      ),
      threadPoolSearchSize: pulumi.decodeOptionalInput(
        map['threadPoolSearchSize'],
        pulumi.decodeInt,
      ),
      threadPoolSearchThrottledQueueSize: pulumi.decodeOptionalInput(
        map['threadPoolSearchThrottledQueueSize'],
        pulumi.decodeInt,
      ),
      threadPoolSearchThrottledSize: pulumi.decodeOptionalInput(
        map['threadPoolSearchThrottledSize'],
        pulumi.decodeInt,
      ),
      threadPoolWriteQueueSize: pulumi.decodeOptionalInput(
        map['threadPoolWriteQueueSize'],
        pulumi.decodeInt,
      ),
      threadPoolWriteSize: pulumi.decodeOptionalInput(
        map['threadPoolWriteSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
