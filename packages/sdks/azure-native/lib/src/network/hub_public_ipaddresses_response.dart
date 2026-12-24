// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_public_ipaddress_response.dart';

/// Public IP addresses associated with azure firewall.
class const HubPublicIPAddressesResponse({
  /// The list of Public IP addresses associated with azure firewall or IP addresses to be retained.
  final pulumi.Input<List<AzureFirewallPublicIPAddressResponse>?>? addresses,

  /// The number of Public IP addresses associated with azure firewall.
  final pulumi.Input<int?>? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallPublicIPAddressResponse>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallPublicIPAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'count': ?count,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallPublicIPAddressResponse.fromMap,
        ),
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
    );
  }
}
