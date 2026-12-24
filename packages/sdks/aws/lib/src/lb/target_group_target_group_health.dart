// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_target_group_health_dns_failover.dart';
import 'target_group_target_group_health_unhealthy_state_routing.dart';

class const TargetGroupTargetGroupHealth({
  /// Block to configure DNS Failover requirements. See DNS Failover below for details on attributes.
  final pulumi.Input<TargetGroupTargetGroupHealthDnsFailover?>? dnsFailover,

  /// Block to configure Unhealthy State Routing requirements. See Unhealthy State Routing below for details on attributes.
  final pulumi.Input<TargetGroupTargetGroupHealthUnhealthyStateRouting?>?
  unhealthyStateRouting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsFailover':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupTargetGroupHealthDnsFailover,
            Map<String, dynamic>
          >(dnsFailover, (value) => value.toMap()),
      'unhealthyStateRouting':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupTargetGroupHealthUnhealthyStateRouting,
            Map<String, dynamic>
          >(unhealthyStateRouting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsFailover: pulumi.decodeOptionalObjectInput(
        map['dnsFailover'],
        TargetGroupTargetGroupHealthDnsFailover.fromMap,
      ),
      unhealthyStateRouting: pulumi.decodeOptionalObjectInput(
        map['unhealthyStateRouting'],
        TargetGroupTargetGroupHealthUnhealthyStateRouting.fromMap,
      ),
    );
  }
}
