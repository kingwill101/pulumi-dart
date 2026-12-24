// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A collection of Cloud VPN tunnel resources. These resources should be redundant HA VPN tunnels that all advertise the same prefixes to Google Cloud. Alternatively, in a passive/active configuration, all tunnels should be capable of advertising the same prefixes.
class const LinkedVpnTunnelsResponse({
  /// A value that controls whether site-to-site data transfer is enabled for these resources. Data transfer is available only in [supported locations](https://cloud.google.com/network-connectivity/docs/network-connectivity-center/concepts/locations).
  required final pulumi.Input<bool> siteToSiteDataTransfer,

  /// The URIs of linked VPN tunnel resources.
  required final pulumi.Input<List<String>> uris,

  /// The VPC network where these VPN tunnels are located.
  required final pulumi.Input<String> vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'siteToSiteDataTransfer': siteToSiteDataTransfer,
      'uris': uris,
      'vpcNetwork': vpcNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siteToSiteDataTransfer: pulumi.decodeInput(
        map['siteToSiteDataTransfer'],
        pulumi.decodeBool,
      ),
      uris: pulumi.decodeInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcNetwork: pulumi.decodeInput(map['vpcNetwork'], pulumi.decodeString),
    );
  }
}
