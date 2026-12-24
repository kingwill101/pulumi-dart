// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_peering_config_target_network_dns_v1beta2.dart';

class const ManagedZonePeeringConfigDnsV1beta2({
  final pulumi.Input<String?>? kind,

  /// The network with which to peer.
  final pulumi.Input<ManagedZonePeeringConfigTargetNetworkDnsV1beta2?>?
  targetNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'targetNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZonePeeringConfigTargetNetworkDnsV1beta2,
            Map<String, dynamic>
          >(targetNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      targetNetwork: pulumi.decodeOptionalObjectInput(
        map['targetNetwork'],
        ManagedZonePeeringConfigTargetNetworkDnsV1beta2.fromMap,
      ),
    );
  }
}
