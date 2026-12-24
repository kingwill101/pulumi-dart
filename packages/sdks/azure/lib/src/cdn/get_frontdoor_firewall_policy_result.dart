// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFrontdoorFirewallPolicy.
class const GetFrontdoorFirewallPolicyResult({
  /// The Front Door Firewall Policy Captcha cookie lifetime in minutes.
  final int? captchaCookieExpirationInMinutes,

  /// The enabled state of the Front Door Firewall Policy.
  final bool? enabled,

  /// The Front Door Profiles frontend endpoints associated with this Front Door Firewall Policy.
  final List<String>? frontendEndpointIds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Front Door Firewall Policy JavaScript challenge cookie lifetime in minutes.
  final int? jsChallengeCookieExpirationInMinutes,

  /// The Front Door Firewall Policy mode.
  final String? mode,
  final String? name,

  /// The redirect URL for the client.
  final String? redirectUrl,
  final String? resourceGroupName,

  /// The sku's pricing tier for this Front Door Firewall Policy.
  final String? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captchaCookieExpirationInMinutes': ?captchaCookieExpirationInMinutes,
      'enabled': ?enabled,
      'frontendEndpointIds': ?frontendEndpointIds,
      'id': ?id,
      'jsChallengeCookieExpirationInMinutes':
          ?jsChallengeCookieExpirationInMinutes,
      'mode': ?mode,
      'name': ?name,
      'redirectUrl': ?redirectUrl,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captchaCookieExpirationInMinutes: pulumi.decodeOptional(
        map['captchaCookieExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      frontendEndpointIds: pulumi.decodeOptional(
        map['frontendEndpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jsChallengeCookieExpirationInMinutes: pulumi.decodeOptional(
        map['jsChallengeCookieExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptional(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
    );
  }
}
