// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthorizationRule resources.
class const AuthorizationRuleState({
  /// The ID of the group to which the authorization rule grants access. One of `accessGroupId` or `authorizeAllGroups` must be set.
  final pulumi.Input<String?>? accessGroupId,

  /// Indicates whether the authorization rule grants access to all clients. One of `accessGroupId` or `authorizeAllGroups` must be set.
  final pulumi.Input<bool?>? authorizeAllGroups,

  /// The ID of the Client VPN endpoint.
  final pulumi.Input<String?>? clientVpnEndpointId,

  /// A brief description of the authorization rule.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The IPv4 or IPv6 address range, in CIDR notation, of the network to which the authorization rule applies.
  final pulumi.Input<String?>? targetNetworkCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGroupId': ?accessGroupId,
      'authorizeAllGroups': ?authorizeAllGroups,
      'clientVpnEndpointId': ?clientVpnEndpointId,
      'description': ?description,
      'region': ?region,
      'targetNetworkCidr': ?targetNetworkCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGroupId: pulumi.decodeOptionalInput(
        map['accessGroupId'],
        pulumi.decodeString,
      ),
      authorizeAllGroups: pulumi.decodeOptionalInput(
        map['authorizeAllGroups'],
        pulumi.decodeBool,
      ),
      clientVpnEndpointId: pulumi.decodeOptionalInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetNetworkCidr: pulumi.decodeOptionalInput(
        map['targetNetworkCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
