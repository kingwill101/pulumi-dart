// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http_route_timeout_idle.dart';
import 'get_route_spec_http_route_timeout_per_request.dart';

class const GetRouteSpecHttpRouteTimeout({
  required final pulumi.Input<List<GetRouteSpecHttpRouteTimeoutIdle>> idles,
  required final pulumi.Input<List<GetRouteSpecHttpRouteTimeoutPerRequest>>
  perRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteTimeoutIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteTimeoutIdle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'perRequests':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttpRouteTimeoutPerRequest>,
            List<Map<String, dynamic>>
          >(
            perRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteTimeoutPerRequest,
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
          GetRouteSpecHttpRouteTimeoutIdle.fromMap,
        ),
      ),
      perRequests: pulumi.decodeInput(
        map['perRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttpRouteTimeoutPerRequest.fromMap,
        ),
      ),
    );
  }
}
