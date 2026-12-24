// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_load_balancer_ingress.dart';

/// IngressLoadBalancerStatus represents the status of a load-balancer.
class const IngressLoadBalancerStatus({
  /// ingress is a list containing ingress points for the load-balancer.
  final pulumi.Input<List<IngressLoadBalancerIngress>?>? ingress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngressLoadBalancerIngress>,
            List<Map<String, dynamic>>
          >(
            ingress,
            (value) =>
                pulumi.Input.encodeList<
                  IngressLoadBalancerIngress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingress: pulumi.decodeOptionalInput(
        map['ingress'],
        (value) =>
            pulumi.decodeObjectList(value, IngressLoadBalancerIngress.fromMap),
      ),
    );
  }
}
