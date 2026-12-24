// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_service_network_pass_through_lb_traffic_policy_zonal_affinity.dart';

class const GetBackendServiceNetworkPassThroughLbTrafficPolicy({
  /// When configured, new connections are load balanced across healthy backend endpoints in the local zone.
  required final pulumi.Input<
    List<GetBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity>
  >
  zonalAffinities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'zonalAffinities':
          pulumi.Input.mapInputValue<
            List<
              GetBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity
            >,
            List<Map<String, dynamic>>
          >(
            zonalAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zonalAffinities: pulumi.decodeInput(
        map['zonalAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity
              .fromMap,
        ),
      ),
    );
  }
}
