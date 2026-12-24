// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_source_details_response.dart';

class const GatewayRouteSetResponse({
  /// List of different Route Sources
  final pulumi.Input<Map<String, List<RouteSourceDetailsResponse>>?>? details,

  /// List of different locations from where the routes are learned
  final pulumi.Input<List<String>?>? locations,

  /// Route Set name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, List<RouteSourceDetailsResponse>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeMapValues<
                  List<RouteSourceDetailsResponse>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        RouteSourceDetailsResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'locations': ?locations,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            RouteSourceDetailsResponse.fromMap,
          ),
        ),
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
