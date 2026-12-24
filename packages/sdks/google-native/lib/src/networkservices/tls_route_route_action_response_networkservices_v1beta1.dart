// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_route_destination_response_networkservices_v1beta1.dart';

/// The specifications for routing traffic and applying associated policies.
class const TlsRouteRouteActionResponseNetworkservicesV1beta1({
  /// The destination services to which traffic should be forwarded. At least one destination service is required.
  required final pulumi.Input<
    List<TlsRouteRouteDestinationResponseNetworkservicesV1beta1>
  >
  destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<TlsRouteRouteDestinationResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRouteDestinationResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsRouteRouteDestinationResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
    );
  }
}
