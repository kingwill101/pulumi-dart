// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_port_status_patch.dart';

/// IngressLoadBalancerIngress represents the status of a load-balancer ingress point.
class const IngressLoadBalancerIngressPatch({
  /// hostname is set for load-balancer ingress points that are DNS based.
  final pulumi.Input<String?>? hostname,

  /// ip is set for load-balancer ingress points that are IP based.
  final pulumi.Input<String?>? ip,

  /// ports provides information about the ports exposed by this LoadBalancer.
  final pulumi.Input<List<IngressPortStatusPatch>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'ip': ?ip,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngressPortStatusPatch>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  IngressPortStatusPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) =>
            pulumi.decodeObjectList(value, IngressPortStatusPatch.fromMap),
      ),
    );
  }
}
