// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lb_get_backend_address_pool_get_backend_address_pool_args_doc}
/// Arguments for getBackendAddressPool.
/// {@endtemplate}
/// {@macro pulumi_lb_get_backend_address_pool_get_backend_address_pool_args_doc}
class const GetBackendAddressPoolArgs({
  /// The ID of the Load Balancer in which the Backend Address Pool exists.
  required final pulumi.Input<String> loadbalancerId,

  /// Specifies the name of the Backend Address Pool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loadbalancerId': loadbalancerId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadbalancerId: pulumi.decodeInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
