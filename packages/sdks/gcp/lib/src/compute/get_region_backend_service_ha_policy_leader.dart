// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_ha_policy_leader_network_endpoint.dart';

class const GetRegionBackendServiceHaPolicyLeader({
  /// A fully-qualified URL of the zonal Network Endpoint Group (NEG) that the leader is
  /// attached to.
  required final pulumi.Input<String> backendGroup,

  /// The network endpoint within the leader.backendGroup that is designated as the leader.
  required final pulumi.Input<
    List<GetRegionBackendServiceHaPolicyLeaderNetworkEndpoint>
  >
  networkEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendGroup': backendGroup,
      'networkEndpoints':
          pulumi.Input.mapInputValue<
            List<GetRegionBackendServiceHaPolicyLeaderNetworkEndpoint>,
            List<Map<String, dynamic>>
          >(
            networkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceHaPolicyLeaderNetworkEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendGroup: pulumi.decodeInput(
        map['backendGroup'],
        pulumi.decodeString,
      ),
      networkEndpoints: pulumi.decodeInput(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceHaPolicyLeaderNetworkEndpoint.fromMap,
        ),
      ),
    );
  }
}
