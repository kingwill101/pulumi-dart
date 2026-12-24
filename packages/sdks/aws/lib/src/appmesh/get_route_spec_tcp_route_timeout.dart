// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_tcp_route_timeout_idle.dart';

class const GetRouteSpecTcpRouteTimeout({
  required final pulumi.Input<List<GetRouteSpecTcpRouteTimeoutIdle>> idles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecTcpRouteTimeoutIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecTcpRouteTimeoutIdle,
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
          GetRouteSpecTcpRouteTimeoutIdle.fromMap,
        ),
      ),
    );
  }
}
