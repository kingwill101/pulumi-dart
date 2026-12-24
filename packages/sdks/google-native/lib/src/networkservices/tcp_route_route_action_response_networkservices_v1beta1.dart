// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_route_destination_response_networkservices_v1beta1.dart';

/// The specifications for routing traffic and applying associated policies.
class const TcpRouteRouteActionResponseNetworkservicesV1beta1({
  /// Optional. The destination services to which traffic should be forwarded. At least one destination service is required. Only one of route destination or original destination can be set.
  required final pulumi.Input<
    List<TcpRouteRouteDestinationResponseNetworkservicesV1beta1>
  >
  destinations,

  /// Optional. If true, Router will use the destination IP and port of the original connection as the destination of the request. Default is false. Only one of route destinations or original destination can be set.
  required final pulumi.Input<bool> originalDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<TcpRouteRouteDestinationResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TcpRouteRouteDestinationResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originalDestination': originalDestination,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TcpRouteRouteDestinationResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      originalDestination: pulumi.decodeInput(
        map['originalDestination'],
        pulumi.decodeBool,
      ),
    );
  }
}
