// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'effective_outbound_ipresponse.dart';
import 'managed_outbound_ips_response.dart';

/// LoadBalancerProfile represents the profile of the cluster public load balancer.
class const LoadBalancerProfileResponse({
  /// The list of effective outbound IP addresses of the public load balancer.
  required final pulumi.Input<List<EffectiveOutboundIPResponse>>
  effectiveOutboundIps,

  /// The desired managed outbound IPs for the cluster public load balancer.
  final pulumi.Input<ManagedOutboundIPsResponse?>? managedOutboundIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveOutboundIps':
          pulumi.Input.mapInputValue<
            List<EffectiveOutboundIPResponse>,
            List<Map<String, dynamic>>
          >(
            effectiveOutboundIps,
            (value) =>
                pulumi.Input.encodeList<
                  EffectiveOutboundIPResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedOutboundIps':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedOutboundIPsResponse,
            Map<String, dynamic>
          >(managedOutboundIps, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveOutboundIps: pulumi.decodeInput(
        map['effectiveOutboundIps'],
        (value) =>
            pulumi.decodeObjectList(value, EffectiveOutboundIPResponse.fromMap),
      ),
      managedOutboundIps: pulumi.decodeOptionalObjectInput(
        map['managedOutboundIps'],
        ManagedOutboundIPsResponse.fromMap,
      ),
    );
  }
}
