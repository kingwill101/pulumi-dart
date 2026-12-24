// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_outbound_ips.dart';

/// LoadBalancerProfile represents the profile of the cluster public load balancer.
class const LoadBalancerProfile({
  /// The desired managed outbound IPs for the cluster public load balancer.
  final pulumi.Input<ManagedOutboundIPs?>? managedOutboundIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedOutboundIps':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedOutboundIPs,
            Map<String, dynamic>
          >(managedOutboundIps, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedOutboundIps: pulumi.decodeOptionalObjectInput(
        map['managedOutboundIps'],
        ManagedOutboundIPs.fromMap,
      ),
    );
  }
}
