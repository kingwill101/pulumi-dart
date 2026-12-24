// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceAdditionalLocation({
  /// The number of compute units in this region.
  required final pulumi.Input<int> capacity,

  /// Gateway URL of the API Management service in the Region.
  required final pulumi.Input<String> gatewayRegionalUrl,

  /// The location name of the additional region among Azure Data center regions.
  required final pulumi.Input<String> location,

  /// Private IP addresses of the API Management service in the additional location, for instances using virtual network mode.
  required final pulumi.Input<List<String>> privateIpAddresses,

  /// ID of the standard SKU IPv4 Public IP. Available only for Premium SKU deployed in a virtual network.
  required final pulumi.Input<String> publicIpAddressId,

  /// Public Static Load Balanced IP addresses of the API Management service in the additional location. Available only for Basic, Standard and Premium SKU.
  required final pulumi.Input<List<String>> publicIpAddresses,

  /// List of the availability zones where API Management is deployed in the additional region exists.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'gatewayRegionalUrl': gatewayRegionalUrl,
      'location': location,
      'privateIpAddresses': privateIpAddresses,
      'publicIpAddressId': publicIpAddressId,
      'publicIpAddresses': publicIpAddresses,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      gatewayRegionalUrl: pulumi.decodeInput(
        map['gatewayRegionalUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateIpAddresses: pulumi.decodeInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
