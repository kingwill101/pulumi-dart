// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_caps_net_ip.dart';
import 'domain_devices_hostdev_caps_net_route.dart';
import 'domain_devices_hostdev_caps_net_source.dart';

class const DomainDevicesHostdevCapsNet({
  /// Configures the IP attributes for the host device's network capabilities, including address settings.
  final pulumi.Input<List<DomainDevicesHostdevCapsNetIp>?>? ips,

  /// Outlines the routing capabilities associated with the host device's network configuration.
  final pulumi.Input<List<DomainDevicesHostdevCapsNetRoute>?>? routes,

  /// Indicates the source parameters related to the host device's network capabilities.
  final pulumi.Input<DomainDevicesHostdevCapsNetSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ips':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesHostdevCapsNetIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesHostdevCapsNetIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesHostdevCapsNetRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesHostdevCapsNetRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevCapsNetSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesHostdevCapsNetIp.fromMap,
        ),
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesHostdevCapsNetRoute.fromMap,
        ),
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevCapsNetSource.fromMap,
      ),
    );
  }
}
