// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_ingress_patch.dart';

/// LoadBalancerStatus represents the status of a load-balancer.
class const LoadBalancerStatusPatch({
  /// Ingress is a list containing ingress points for the load-balancer. Traffic intended for the service should be sent to these ingress points.
  final pulumi.Input<List<LoadBalancerIngressPatch>?>? ingress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerIngressPatch>,
            List<Map<String, dynamic>>
          >(
            ingress,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerIngressPatch,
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
            pulumi.decodeObjectList(value, LoadBalancerIngressPatch.fromMap),
      ),
    );
  }
}
