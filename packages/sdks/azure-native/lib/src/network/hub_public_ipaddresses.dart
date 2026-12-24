// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_public_ipaddress.dart';

/// Public IP addresses associated with azure firewall.
class const HubPublicIPAddresses({
  /// The list of Public IP addresses associated with azure firewall or IP addresses to be retained.
  final pulumi.Input<List<AzureFirewallPublicIPAddress>?>? addresses,

  /// The number of Public IP addresses associated with azure firewall.
  final pulumi.Input<int?>? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallPublicIPAddress>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallPublicIPAddress,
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
          AzureFirewallPublicIPAddress.fromMap,
        ),
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
    );
  }
}
