// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_peering_config_target_network.dart';

class const ManagedZonePeeringConfig({
  /// The network with which to peer.
  /// Structure is documented below.
  required final pulumi.Input<ManagedZonePeeringConfigTargetNetwork>
  targetNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetNetwork':
          pulumi.Input.mapInputValue<
            ManagedZonePeeringConfigTargetNetwork,
            Map<String, dynamic>
          >(targetNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetNetwork: pulumi.decodeObjectInput(
        map['targetNetwork'],
        ManagedZonePeeringConfigTargetNetwork.fromMap,
      ),
    );
  }
}
