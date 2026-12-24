// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_network_pass_through_lb_traffic_policy_zonal_affinity.dart';

class const GetRegionBackendServiceNetworkPassThroughLbTrafficPolicy({
  /// When configured, new connections are load balanced across healthy backend endpoints in the local zone.
  required final pulumi.Input<
    List<GetRegionBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity>
  >
  zonalAffinities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'zonalAffinities':
          pulumi.Input.mapInputValue<
            List<
              GetRegionBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity
            >,
            List<Map<String, dynamic>>
          >(
            zonalAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity,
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
          GetRegionBackendServiceNetworkPassThroughLbTrafficPolicyZonalAffinity
              .fromMap,
        ),
      ),
    );
  }
}
