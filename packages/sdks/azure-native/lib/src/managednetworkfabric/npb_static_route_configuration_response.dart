// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bfd_configuration_response.dart';
import 'static_route_properties_response.dart';

/// NPB Static Route Configuration properties.
class const NpbStaticRouteConfigurationResponse({
  /// BFD Configuration properties.
  final pulumi.Input<BfdConfigurationResponse?>? bfdConfiguration,

  /// List of IPv4 Routes.
  final pulumi.Input<List<StaticRoutePropertiesResponse>?>? ipv4Routes,

  /// List of IPv6 Routes.
  final pulumi.Input<List<StaticRoutePropertiesResponse>?>? ipv6Routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bfdConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BfdConfigurationResponse,
            Map<String, dynamic>
          >(bfdConfiguration, (value) => value.toMap()),
      'ipv4Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRoutePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            ipv4Routes,
            (value) =>
                pulumi.Input.encodeList<
                  StaticRoutePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRoutePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Routes,
            (value) =>
                pulumi.Input.encodeList<
                  StaticRoutePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bfdConfiguration: pulumi.decodeOptionalObjectInput(
        map['bfdConfiguration'],
        BfdConfigurationResponse.fromMap,
      ),
      ipv4Routes: pulumi.decodeOptionalInput(
        map['ipv4Routes'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticRoutePropertiesResponse.fromMap,
        ),
      ),
      ipv6Routes: pulumi.decodeOptionalInput(
        map['ipv6Routes'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticRoutePropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
