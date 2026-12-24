// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallEndpointEndpointSettings({
  /// The Palo Alto Networks content cloud region of the firewall endpoint,
  /// for example `US_CENTRAL` or `CANADA`. See
  /// [API docs](https://docs.cloud.google.com/firewall/docs/reference/network-security/rest/v1beta1/organizations.locations.firewallEndpoints#contentcloudregion)
  /// for the list of supported regions.
  final pulumi.Input<String?>? contentCloudRegion,

  /// Whether to block HTTP partial responses for the firewall endpoint.
  /// When `true`, resumption of blocked malicious HTTP file downloads is
  /// blocked by the firewall. `false` provides maximum availability, `true`
  /// provides maximum security.
  final pulumi.Input<bool?>? httpPartialResponseBlocked,

  /// Indicates whether Jumbo Frames are enabled for the firewall endpoint.
  final pulumi.Input<bool?>? jumboFramesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentCloudRegion': ?contentCloudRegion,
      'httpPartialResponseBlocked': ?httpPartialResponseBlocked,
      'jumboFramesEnabled': ?jumboFramesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentCloudRegion: pulumi.decodeOptionalInput(
        map['contentCloudRegion'],
        pulumi.decodeString,
      ),
      httpPartialResponseBlocked: pulumi.decodeOptionalInput(
        map['httpPartialResponseBlocked'],
        pulumi.decodeBool,
      ),
      jumboFramesEnabled: pulumi.decodeOptionalInput(
        map['jumboFramesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
