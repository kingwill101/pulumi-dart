// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cache_cache_usage_limits_data_storage.dart';
import 'serverless_cache_cache_usage_limits_ecpu_per_second.dart';

class const ServerlessCacheCacheUsageLimits({
  /// The maximum data storage limit in the cache, expressed in Gigabytes. See `dataStorage` Block for details.
  final pulumi.Input<ServerlessCacheCacheUsageLimitsDataStorage?>? dataStorage,

  /// The configuration for the number of ElastiCache Processing Units (ECPU) the cache can consume per second. See `ecpuPerSecond` Block for details.
  final pulumi.Input<List<ServerlessCacheCacheUsageLimitsEcpuPerSecond>?>?
  ecpuPerSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStorage':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessCacheCacheUsageLimitsDataStorage,
            Map<String, dynamic>
          >(dataStorage, (value) => value.toMap()),
      'ecpuPerSeconds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCacheCacheUsageLimitsEcpuPerSecond>,
            List<Map<String, dynamic>>
          >(
            ecpuPerSeconds,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCacheCacheUsageLimitsEcpuPerSecond,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStorage: pulumi.decodeOptionalObjectInput(
        map['dataStorage'],
        ServerlessCacheCacheUsageLimitsDataStorage.fromMap,
      ),
      ecpuPerSeconds: pulumi.decodeOptionalInput(
        map['ecpuPerSeconds'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerlessCacheCacheUsageLimitsEcpuPerSecond.fromMap,
        ),
      ),
    );
  }
}
