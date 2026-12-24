// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_header_match_response.dart';
import 'grpc_route_method_match_response.dart';

/// Criteria for matching traffic. A RouteMatch will be considered to match when all supplied fields match.
class const GrpcRouteRouteMatchResponse({
  /// Optional. Specifies a collection of headers to match.
  required final pulumi.Input<List<GrpcRouteHeaderMatchResponse>> headers,

  /// Optional. A gRPC method to match against. If this field is empty or omitted, will match all methods.
  required final pulumi.Input<GrpcRouteMethodMatchResponse> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GrpcRouteHeaderMatchResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GrpcRouteHeaderMatchResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method':
          pulumi.Input.mapInputValue<
            GrpcRouteMethodMatchResponse,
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
          GrpcRouteHeaderMatchResponse.fromMap,
        ),
      ),
      method: pulumi.decodeObjectInput(
        map['method'],
        GrpcRouteMethodMatchResponse.fromMap,
      ),
    );
  }
}
