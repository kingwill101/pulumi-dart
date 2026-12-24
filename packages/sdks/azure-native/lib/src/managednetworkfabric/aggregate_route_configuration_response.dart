// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_route_response.dart';

/// List of IPv4 and IPv6 aggregate routes.
class const AggregateRouteConfigurationResponse({
  /// List of IPv4 Route prefixes.
  final pulumi.Input<List<AggregateRouteResponse>?>? ipv4Routes,

  /// List of Ipv6Routes prefixes.
  final pulumi.Input<List<AggregateRouteResponse>?>? ipv6Routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AggregateRouteResponse>,
            List<Map<String, dynamic>>
          >(
            ipv4Routes,
            (value) =>
                pulumi.Input.encodeList<
                  AggregateRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AggregateRouteResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Routes,
            (value) =>
                pulumi.Input.encodeList<
                  AggregateRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Routes: pulumi.decodeOptionalInput(
        map['ipv4Routes'],
        (value) =>
            pulumi.decodeObjectList(value, AggregateRouteResponse.fromMap),
      ),
      ipv6Routes: pulumi.decodeOptionalInput(
        map['ipv6Routes'],
        (value) =>
            pulumi.decodeObjectList(value, AggregateRouteResponse.fromMap),
      ),
    );
  }
}
