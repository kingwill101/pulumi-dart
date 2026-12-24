// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_link_bgp_settings_response.dart';
import 'vpn_link_provider_properties_response.dart';

/// VpnSiteLink Resource.
class const VpnSiteLinkResponse({
  /// The set of bgp properties.
  final pulumi.Input<VpnLinkBgpSettingsResponse?>? bgpProperties,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// FQDN of vpn-site-link.
  final pulumi.Input<String?>? fqdn,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The ip-address for the vpn-site-link.
  final pulumi.Input<String?>? ipAddress,

  /// The link provider properties.
  final pulumi.Input<VpnLinkProviderPropertiesResponse?>? linkProperties,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the VPN site link resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnLinkBgpSettingsResponse,
            Map<String, dynamic>
          >(bgpProperties, (value) => value.toMap()),
      'etag': etag,
      'fqdn': ?fqdn,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'linkProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnLinkProviderPropertiesResponse,
            Map<String, dynamic>
          >(linkProperties, (value) => value.toMap()),
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpProperties: pulumi.decodeOptionalObjectInput(
        map['bgpProperties'],
        VpnLinkBgpSettingsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      linkProperties: pulumi.decodeOptionalObjectInput(
        map['linkProperties'],
        VpnLinkProviderPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
