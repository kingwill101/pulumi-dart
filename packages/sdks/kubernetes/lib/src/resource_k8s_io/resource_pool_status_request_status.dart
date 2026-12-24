// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/condition.dart';
import 'pool_status.dart';

/// ResourcePoolStatusRequestStatus contains the calculated pool status information.
class const ResourcePoolStatusRequestStatus({
  /// Conditions provide information about the state of the request. A condition with type=Complete or type=Failed will always be set when the status is populated.
  ///
  /// Known condition types: - "Complete": True when the request has been processed successfully - "Failed": True when the request could not be processed
  final pulumi.Input<List<Condition>?>? conditions,

  /// PoolCount is the total number of pools that matched the filter criteria, regardless of truncation. This helps users understand how many pools exist even when the response is truncated. A value of 0 means no pools matched the filter criteria.
  required final pulumi.Input<int> poolCount,

  /// Pools contains the first `spec.limit` matching pools, sorted by driver then pool name. If `len(pools) &lt; poolCount`, the list was truncated. When omitted, no pools matched the request filters.
  final pulumi.Input<List<PoolStatus>?>? pools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'poolCount': poolCount,
      'pools':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolStatus>,
            List<Map<String, dynamic>>
          >(
            pools,
            (value) =>
                pulumi.Input.encodeList<PoolStatus, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
      poolCount: pulumi.decodeInput(map['poolCount'], pulumi.decodeInt),
      pools: pulumi.decodeOptionalInput(
        map['pools'],
        (value) => pulumi.decodeObjectList(value, PoolStatus.fromMap),
      ),
    );
  }
}
