// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_timeout_idle.dart';
import 'get_route_spec_grpc_route_timeout_per_request.dart';

class const GetRouteSpecGrpcRouteTimeout({
  required final pulumi.Input<List<GetRouteSpecGrpcRouteTimeoutIdle>> idles,
  required final pulumi.Input<List<GetRouteSpecGrpcRouteTimeoutPerRequest>>
  perRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteTimeoutIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteTimeoutIdle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'perRequests':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteTimeoutPerRequest>,
            List<Map<String, dynamic>>
          >(
            perRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteTimeoutPerRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idles: pulumi.decodeInput(
        map['idles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteTimeoutIdle.fromMap,
        ),
      ),
      perRequests: pulumi.decodeInput(
        map['perRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteTimeoutPerRequest.fromMap,
        ),
      ),
    );
  }
}
