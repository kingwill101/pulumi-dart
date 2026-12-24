// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_types_load_balancer_type.dart';

/// Result data returned by getLoadBalancerTypes.
class const GetLoadBalancerTypesResult({
  /// The ID of this resource.
  final String? id,
  final List<GetLoadBalancerTypesLoadBalancerType>? loadBalancerTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'loadBalancerTypes': ?switch (loadBalancerTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerTypesLoadBalancerType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerTypes: pulumi.decodeOptional(
        map['loadBalancerTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerTypesLoadBalancerType.fromMap,
        ),
      ),
    );
  }
}
