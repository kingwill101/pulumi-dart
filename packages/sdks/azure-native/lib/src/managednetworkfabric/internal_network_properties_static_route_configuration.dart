// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bfd_configuration.dart';
import 'static_route_properties.dart';

/// Static Route Configuration properties.
class InternalNetworkPropertiesStaticRouteConfiguration {
  /// BFD configuration properties
  final pulumi.Input<BfdConfiguration?>? bfdConfiguration;

  /// Extension. Example: NoExtension | NPB.
  final pulumi.Input<dynamic>? extension;

  /// List of IPv4 Routes.
  final pulumi.Input<List<StaticRouteProperties>?>? ipv4Routes;

  /// List of IPv6 Routes.
  final pulumi.Input<List<StaticRouteProperties>?>? ipv6Routes;

  /// Creates a new [InternalNetworkPropertiesStaticRouteConfiguration].
  /// [bfdConfiguration] BFD configuration properties
  /// [extension] Extension. Example: NoExtension | NPB.
  /// [ipv4Routes] List of IPv4 Routes.
  /// [ipv6Routes] List of IPv6 Routes.
  new({
    this.bfdConfiguration,
    pulumi.Input<dynamic>? extension,
    this.ipv4Routes,
    this.ipv6Routes,
  }) : extension = extension ?? pulumi.Input.fromValue('NoExtension');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bfdConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BfdConfiguration,
            Map<String, dynamic>
          >(bfdConfiguration, (value) => value.toMap()),
      'extension': ?extension,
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
      extension: pulumi.decodeOptionalInput(map['extension'], (value) => value),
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
