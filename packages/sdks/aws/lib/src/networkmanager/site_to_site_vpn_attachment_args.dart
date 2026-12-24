// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_site_to_site_vpn_attachment_site_to_site_vpn_attachment_args_doc}
/// The set of arguments for SiteToSiteVpnAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_site_to_site_vpn_attachment_site_to_site_vpn_attachment_args_doc}
class const SiteToSiteVpnAttachmentArgs({
  /// ID of a core network for the VPN attachment.
  required final pulumi.Input<String> coreNetworkId,

  /// Routing policy label to apply to the Site-to-Site VPN attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the site-to-site VPN connection.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpnConnectionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'routingPolicyLabel': ?routingPolicyLabel,
      'tags': ?tags,
      'vpnConnectionArn': vpnConnectionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpnConnectionArn: pulumi.decodeInput(
        map['vpnConnectionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
