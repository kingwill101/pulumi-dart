// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_peering_config_target_network.dart';

class const ManagedZonePeeringConfig({
  final pulumi.Input<String?>? kind,

  /// The network with which to peer.
  final pulumi.Input<ManagedZonePeeringConfigTargetNetwork?>? targetNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'targetNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZonePeeringConfigTargetNetwork,
            Map<String, dynamic>
          >(targetNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      targetNetwork: pulumi.decodeOptionalObjectInput(
        map['targetNetwork'],
        ManagedZonePeeringConfigTargetNetwork.fromMap,
      ),
    );
  }
}
