// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pool_filter.dart';

/// {@template pulumi_index_get_load_balancer_pool_get_load_balancer_pool_args_doc}
/// Arguments for getLoadBalancerPool.
/// {@endtemplate}
/// {@macro pulumi_index_get_load_balancer_pool_get_load_balancer_pool_args_doc}
class const GetLoadBalancerPoolArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetLoadBalancerPoolFilter?>? filter,
  final pulumi.Input<String?>? poolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetLoadBalancerPoolFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'poolId': ?poolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetLoadBalancerPoolFilter.fromMap,
      ),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
    );
  }
}
