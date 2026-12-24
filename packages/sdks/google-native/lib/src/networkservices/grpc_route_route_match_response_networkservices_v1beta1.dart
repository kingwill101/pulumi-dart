// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_header_match_response_networkservices_v1beta1.dart';
import 'grpc_route_method_match_response_networkservices_v1beta1.dart';

/// Criteria for matching traffic. A RouteMatch will be considered to match when all supplied fields match.
class const GrpcRouteRouteMatchResponseNetworkservicesV1beta1({
  /// Optional. Specifies a collection of headers to match.
  required final pulumi.Input<
    List<GrpcRouteHeaderMatchResponseNetworkservicesV1beta1>
  >
  headers,

  /// Optional. A gRPC method to match against. If this field is empty or omitted, will match all methods.
  required final pulumi.Input<
    GrpcRouteMethodMatchResponseNetworkservicesV1beta1
  >
  method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GrpcRouteHeaderMatchResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GrpcRouteHeaderMatchResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method':
          pulumi.Input.mapInputValue<
            GrpcRouteMethodMatchResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(method, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GrpcRouteHeaderMatchResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      method: pulumi.decodeObjectInput(
        map['method'],
        GrpcRouteMethodMatchResponseNetworkservicesV1beta1.fromMap,
      ),
    );
  }
}
