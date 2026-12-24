// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bfd_configuration.dart';
import 'static_route_properties.dart';

/// NPB Static Route Configuration properties.
class const NpbStaticRouteConfiguration({
  /// BFD Configuration properties.
  final pulumi.Input<BfdConfiguration?>? bfdConfiguration,

  /// List of IPv4 Routes.
  final pulumi.Input<List<StaticRouteProperties>?>? ipv4Routes,

  /// List of IPv6 Routes.
  final pulumi.Input<List<StaticRouteProperties>?>? ipv6Routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bfdConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BfdConfiguration,
            Map<String, dynamic>
          >(bfdConfiguration, (value) => value.toMap()),
      'ipv4Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRouteProperties>,
            List<Map<String, dynamic>>
          >(
            ipv4Routes,
            (value) =>
                pulumi.Input.encodeList<
                  StaticRouteProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6Routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRouteProperties>,
            List<Map<String, dynamic>>
          >(
            ipv6Routes,
            (value) =>
                pulumi.Input.encodeList<
                  StaticRouteProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bfdConfiguration: pulumi.decodeOptionalObjectInput(
        map['bfdConfiguration'],
        BfdConfiguration.fromMap,
      ),
      ipv4Routes: pulumi.decodeOptionalInput(
        map['ipv4Routes'],
        (value) =>
            pulumi.decodeObjectList(value, StaticRouteProperties.fromMap),
      ),
      ipv6Routes: pulumi.decodeOptionalInput(
        map['ipv6Routes'],
        (value) =>
            pulumi.decodeObjectList(value, StaticRouteProperties.fromMap),
      ),
    );
  }
}
