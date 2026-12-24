// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorFrontendEndpoint({
  /// Specifies the host name of the `frontendEndpoint`. Must be a domain name. In order to use a name.azurefd.net domain, the name value must match the Front Door name.
  required final pulumi.Input<String> hostName,

  /// The ID of the FrontDoor.
  final pulumi.Input<String?>? id,

  /// Specifies the name of the `frontendEndpoint`.
  required final pulumi.Input<String> name,

  /// Whether to allow session affinity on this host. Valid options are `true` or `false` Defaults to `false`.
  final pulumi.Input<bool?>? sessionAffinityEnabled,

  /// The TTL to use in seconds for session affinity, if applicable. Defaults to `0`.
  final pulumi.Input<int?>? sessionAffinityTtlSeconds,

  /// Defines the Web Application Firewall policy `ID` for each host.
  final pulumi.Input<String?>? webApplicationFirewallPolicyLinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'id': ?id,
      'name': name,
      'sessionAffinityEnabled': ?sessionAffinityEnabled,
      'sessionAffinityTtlSeconds': ?sessionAffinityTtlSeconds,
      'webApplicationFirewallPolicyLinkId': ?webApplicationFirewallPolicyLinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sessionAffinityEnabled: pulumi.decodeOptionalInput(
        map['sessionAffinityEnabled'],
        pulumi.decodeBool,
      ),
      sessionAffinityTtlSeconds: pulumi.decodeOptionalInput(
        map['sessionAffinityTtlSeconds'],
        pulumi.decodeInt,
      ),
      webApplicationFirewallPolicyLinkId: pulumi.decodeOptionalInput(
        map['webApplicationFirewallPolicyLinkId'],
        pulumi.decodeString,
      ),
    );
  }
}
