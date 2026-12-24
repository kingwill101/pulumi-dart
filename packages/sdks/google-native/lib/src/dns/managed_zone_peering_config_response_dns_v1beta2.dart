// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_peering_config_target_network_response_dns_v1beta2.dart';

class const ManagedZonePeeringConfigResponseDnsV1beta2({
  required final pulumi.Input<String> kind,

  /// The network with which to peer.
  required final pulumi.Input<
    ManagedZonePeeringConfigTargetNetworkResponseDnsV1beta2
  >
  targetNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'targetNetwork':
          pulumi.Input.mapInputValue<
            ManagedZonePeeringConfigTargetNetworkResponseDnsV1beta2,
            Map<String, dynamic>
          >(targetNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      targetNetwork: pulumi.decodeObjectInput(
        map['targetNetwork'],
        ManagedZonePeeringConfigTargetNetworkResponseDnsV1beta2.fromMap,
      ),
    );
  }
}
