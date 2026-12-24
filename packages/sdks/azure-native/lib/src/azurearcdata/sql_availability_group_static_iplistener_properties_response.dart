// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_availability_group_static_iplistener_properties_response_ip_v4_addresses_and_masks.dart';

/// The properties of a static IP Arc Sql availability group listener
class const SqlAvailabilityGroupStaticIPListenerPropertiesResponse({
  /// the DNS name for the listener.
  final pulumi.Input<String?>? dnsName,

  /// IP V4 Addresses and masks for the listener.
  final pulumi.Input<
    List<
      SqlAvailabilityGroupStaticIPListenerPropertiesResponseIpV4AddressesAndMasks
    >?
  >?
  ipV4AddressesAndMasks,

  /// IP V6 Addresses for the listener
  final pulumi.Input<List<String>?>? ipV6Addresses,

  /// Network port for the listener. Default is 1433.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'ipV4AddressesAndMasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SqlAvailabilityGroupStaticIPListenerPropertiesResponseIpV4AddressesAndMasks
            >,
            List<Map<String, dynamic>>
          >(
            ipV4AddressesAndMasks,
            (value) =>
                pulumi.Input.encodeList<
                  SqlAvailabilityGroupStaticIPListenerPropertiesResponseIpV4AddressesAndMasks,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipV6Addresses': ?ipV6Addresses,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      ipV4AddressesAndMasks: pulumi.decodeOptionalInput(
        map['ipV4AddressesAndMasks'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlAvailabilityGroupStaticIPListenerPropertiesResponseIpV4AddressesAndMasks
              .fromMap,
        ),
      ),
      ipV6Addresses: pulumi.decodeOptionalInput(
        map['ipV6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
