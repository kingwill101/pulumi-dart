// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancers_load_balancer.dart';

/// Result data returned by getLoadBalancers.
class const GetLoadBalancersResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (list) List of all matching load balancers. See `data.hcloud_load_balancer` for schema.
  final List<GetLoadBalancersLoadBalancer>? loadBalancers,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'loadBalancers': ?switch (loadBalancers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancersLoadBalancer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancers: pulumi.decodeOptional(
        map['loadBalancers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancer.fromMap,
        ),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
