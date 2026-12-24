// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_cache_cache_usage_limits_data_storage.dart';
import 'get_serverless_cache_cache_usage_limits_ecpu_per_second.dart';

class const GetServerlessCacheCacheUsageLimits({
  /// The maximum data storage limit in the cache, expressed in Gigabytes. See `dataStorage` Block for details.
  required final pulumi.Input<GetServerlessCacheCacheUsageLimitsDataStorage>
  dataStorage,

  /// The configured number of ElastiCache Processing Units (ECPU) the cache can consume per second. See `ecpuPerSecond` Block for details.
  required final pulumi.Input<GetServerlessCacheCacheUsageLimitsEcpuPerSecond>
  ecpuPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStorage':
          pulumi.Input.mapInputValue<
            GetServerlessCacheCacheUsageLimitsDataStorage,
            Map<String, dynamic>
          >(dataStorage, (value) => value.toMap()),
      'ecpuPerSecond':
          pulumi.Input.mapInputValue<
            GetServerlessCacheCacheUsageLimitsEcpuPerSecond,
            Map<String, dynamic>
          >(ecpuPerSecond, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStorage: pulumi.decodeObjectInput(
        map['dataStorage'],
        GetServerlessCacheCacheUsageLimitsDataStorage.fromMap,
      ),
      ecpuPerSecond: pulumi.decodeObjectInput(
        map['ecpuPerSecond'],
        GetServerlessCacheCacheUsageLimitsEcpuPerSecond.fromMap,
      ),
    );
  }
}
