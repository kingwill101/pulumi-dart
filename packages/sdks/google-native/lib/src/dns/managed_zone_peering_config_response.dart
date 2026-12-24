// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_peering_config_target_network_response.dart';

class const ManagedZonePeeringConfigResponse({
  required final pulumi.Input<String> kind,

  /// The network with which to peer.
  required final pulumi.Input<ManagedZonePeeringConfigTargetNetworkResponse>
  targetNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'targetNetwork':
          pulumi.Input.mapInputValue<
            ManagedZonePeeringConfigTargetNetworkResponse,
            Map<String, dynamic>
          >(targetNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      targetNetwork: pulumi.decodeObjectInput(
        map['targetNetwork'],
        ManagedZonePeeringConfigTargetNetworkResponse.fromMap,
      ),
    );
  }
}
