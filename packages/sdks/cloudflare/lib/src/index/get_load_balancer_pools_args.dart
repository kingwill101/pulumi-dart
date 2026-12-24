// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_load_balancer_pools_get_load_balancer_pools_args_doc}
/// Arguments for getLoadBalancerPools.
/// {@endtemplate}
/// {@macro pulumi_index_get_load_balancer_pools_get_load_balancer_pools_args_doc}
class const GetLoadBalancerPoolsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  final pulumi.Input<String?>? monitor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'monitor': ?monitor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      monitor: pulumi.decodeOptionalInput(map['monitor'], pulumi.decodeString),
    );
  }
}
