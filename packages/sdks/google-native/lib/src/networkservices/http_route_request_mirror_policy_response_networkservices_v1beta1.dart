// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_destination_response_networkservices_v1beta1.dart';

/// Specifies the policy on how requests are shadowed to a separate mirrored destination service. The proxy does not wait for responses from the shadow service. Prior to sending traffic to the shadow service, the host/authority header is suffixed with -shadow.
class const HttpRouteRequestMirrorPolicyResponseNetworkservicesV1beta1({
  /// The destination the requests will be mirrored to. The weight of the destination will be ignored.
  required final pulumi.Input<
    HttpRouteDestinationResponseNetworkservicesV1beta1
  >
  destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            HttpRouteDestinationResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        HttpRouteDestinationResponseNetworkservicesV1beta1.fromMap,
      ),
    );
  }
}
