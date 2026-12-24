// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_additional_location_virtual_network_configuration.dart';

class const ServiceAdditionalLocation({
  /// The number of compute units in this region. Defaults to the capacity of the main region.
  final pulumi.Input<int?>? capacity,

  /// Only valid for an Api Management service deployed in multiple locations. This can be used to disable the gateway in this additional location.
  final pulumi.Input<bool?>? gatewayDisabled,

  /// The URL of the Regional Gateway for the API Management Service in the specified region.
  final pulumi.Input<String?>? gatewayRegionalUrl,

  /// The name of the Azure Region in which the API Management Service should be expanded to.
  required final pulumi.Input<String> location,

  /// The Private IP addresses of the API Management Service. Available only when the API Manager instance is using Virtual Network mode.
  final pulumi.Input<List<String>?>? privateIpAddresses,

  /// ID of a standard SKU IPv4 Public IP.
  ///
  /// &gt; **Note:** Availability zones and custom public IPs are only supported in the Premium tier.
  final pulumi.Input<String?>? publicIpAddressId,

  /// Public Static Load Balanced IP addresses of the API Management service in the additional location. Available only for Basic, Standard and Premium SKU.
  final pulumi.Input<List<String>?>? publicIpAddresses,

  /// A `virtualNetworkConfiguration` block as defined below. Required when `virtualNetworkType` is `External` or `Internal`.
  final pulumi.Input<ServiceAdditionalLocationVirtualNetworkConfiguration?>?
  virtualNetworkConfiguration,

  /// A list of availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'gatewayDisabled': ?gatewayDisabled,
      'gatewayRegionalUrl': ?gatewayRegionalUrl,
      'location': location,
      'privateIpAddresses': ?privateIpAddresses,
      'publicIpAddressId': ?publicIpAddressId,
      'publicIpAddresses': ?publicIpAddresses,
      'virtualNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAdditionalLocationVirtualNetworkConfiguration,
            Map<String, dynamic>
          >(virtualNetworkConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      gatewayDisabled: pulumi.decodeOptionalInput(
        map['gatewayDisabled'],
        pulumi.decodeBool,
      ),
      gatewayRegionalUrl: pulumi.decodeOptionalInput(
        map['gatewayRegionalUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkConfiguration'],
        ServiceAdditionalLocationVirtualNetworkConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
