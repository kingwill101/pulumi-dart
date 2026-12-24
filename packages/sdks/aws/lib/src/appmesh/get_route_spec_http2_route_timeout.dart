// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http2_route_timeout_idle.dart';
import 'get_route_spec_http2_route_timeout_per_request.dart';

class const GetRouteSpecHttp2RouteTimeout({
  required final pulumi.Input<List<GetRouteSpecHttp2RouteTimeoutIdle>> idles,
  required final pulumi.Input<List<GetRouteSpecHttp2RouteTimeoutPerRequest>>
  perRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteTimeoutIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteTimeoutIdle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'perRequests':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteTimeoutPerRequest>,
            List<Map<String, dynamic>>
          >(
            perRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteTimeoutPerRequest,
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
          GetRouteSpecHttp2RouteTimeoutIdle.fromMap,
        ),
      ),
      perRequests: pulumi.decodeInput(
        map['perRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteTimeoutPerRequest.fromMap,
        ),
      ),
    );
  }
}
