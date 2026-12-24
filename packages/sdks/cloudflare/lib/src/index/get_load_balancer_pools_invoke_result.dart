// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pools_result.dart';

/// Result data returned by getLoadBalancerPools.
class const GetLoadBalancerPoolsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  final String? monitor,

  /// The items returned by the data source
  final List<GetLoadBalancerPoolsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'monitor': ?monitor,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerPoolsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      monitor: pulumi.decodeOptional(map['monitor'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerPoolsResult.fromMap),
      ),
    );
  }
}
