// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route_response.dart';

/// VirtualHub route table.
class const VirtualHubRouteTableResponse({
  /// List of all routes.
  final pulumi.Input<List<VirtualHubRouteResponse>?>? routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRouteResponse>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHubRouteResponse.fromMap),
      ),
    );
  }
}
