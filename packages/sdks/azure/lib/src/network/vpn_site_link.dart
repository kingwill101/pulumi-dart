// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_site_link_bgp.dart';

class const VpnSiteLink({
  /// A `bgp` block as defined above.
  ///
  /// &gt; **Note:** The `link.bgp` has to be set when the `addressCidrs` isn't specified.
  final pulumi.Input<VpnSiteLinkBgp?>? bgp,

  /// The FQDN of this VPN Site Link.
  final pulumi.Input<String?>? fqdn,

  /// The ID of the VPN Site Link.
  final pulumi.Input<String?>? id,

  /// The IP address of this VPN Site Link.
  ///
  /// &gt; **Note:** Either `fqdn` or `ipAddress` should be specified.
  final pulumi.Input<String?>? ipAddress,

  /// The name which should be used for this VPN Site Link.
  required final pulumi.Input<String> name,

  /// The name of the physical link at the VPN Site. Example: `ATT`, `Verizon`.
  final pulumi.Input<String?>? providerName,

  /// The speed of the VPN device at the branch location in unit of mbps. Defaults to `0`.
  final pulumi.Input<int?>? speedInMbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<
            VpnSiteLinkBgp,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'fqdn': ?fqdn,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'name': name,
      'providerName': ?providerName,
      'speedInMbps': ?speedInMbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeOptionalObjectInput(map['bgp'], VpnSiteLinkBgp.fromMap),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      speedInMbps: pulumi.decodeOptionalInput(
        map['speedInMbps'],
        pulumi.decodeInt,
      ),
    );
  }
}
