// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_backend_service_ha_policy_leader_network_endpoint.dart';

class const RegionBackendServiceHaPolicyLeader({
  /// A fully-qualified URL of the zonal Network Endpoint Group (NEG) that the leader is
  /// attached to.
  final pulumi.Input<String?>? backendGroup,

  /// The network endpoint within the leader.backendGroup that is designated as the leader.
  /// Structure is documented below.
  final pulumi.Input<RegionBackendServiceHaPolicyLeaderNetworkEndpoint?>?
  networkEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendGroup': ?backendGroup,
      'networkEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceHaPolicyLeaderNetworkEndpoint,
            Map<String, dynamic>
          >(networkEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendGroup: pulumi.decodeOptionalInput(
        map['backendGroup'],
        pulumi.decodeString,
      ),
      networkEndpoint: pulumi.decodeOptionalObjectInput(
        map['networkEndpoint'],
        RegionBackendServiceHaPolicyLeaderNetworkEndpoint.fromMap,
      ),
    );
  }
}
