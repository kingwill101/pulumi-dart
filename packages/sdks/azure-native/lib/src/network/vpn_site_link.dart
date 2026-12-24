// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_link_bgp_settings.dart';
import 'vpn_link_provider_properties.dart';

/// VpnSiteLink Resource.
class const VpnSiteLink({
  /// The set of bgp properties.
  final pulumi.Input<VpnLinkBgpSettings?>? bgpProperties,

  /// FQDN of vpn-site-link.
  final pulumi.Input<String?>? fqdn,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The ip-address for the vpn-site-link.
  final pulumi.Input<String?>? ipAddress,

  /// The link provider properties.
  final pulumi.Input<VpnLinkProviderProperties?>? linkProperties,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnLinkBgpSettings,
            Map<String, dynamic>
          >(bgpProperties, (value) => value.toMap()),
      'fqdn': ?fqdn,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'linkProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnLinkProviderProperties,
            Map<String, dynamic>
          >(linkProperties, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpProperties: pulumi.decodeOptionalObjectInput(
        map['bgpProperties'],
        VpnLinkBgpSettings.fromMap,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      linkProperties: pulumi.decodeOptionalObjectInput(
        map['linkProperties'],
        VpnLinkProviderProperties.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
