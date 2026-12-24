// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2clientvpn_authorization_rule_authorization_rule_args_doc}
/// The set of arguments for AuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_ec2clientvpn_authorization_rule_authorization_rule_args_doc}
class const AuthorizationRuleArgs({
  /// The ID of the group to which the authorization rule grants access. One of `accessGroupId` or `authorizeAllGroups` must be set.
  final pulumi.Input<String?>? accessGroupId,

  /// Indicates whether the authorization rule grants access to all clients. One of `accessGroupId` or `authorizeAllGroups` must be set.
  final pulumi.Input<bool?>? authorizeAllGroups,

  /// The ID of the Client VPN endpoint.
  required final pulumi.Input<String> clientVpnEndpointId,

  /// A brief description of the authorization rule.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The IPv4 or IPv6 address range, in CIDR notation, of the network to which the authorization rule applies.
  required final pulumi.Input<String> targetNetworkCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGroupId': ?accessGroupId,
      'authorizeAllGroups': ?authorizeAllGroups,
      'clientVpnEndpointId': clientVpnEndpointId,
      'description': ?description,
      'region': ?region,
      'targetNetworkCidr': targetNetworkCidr,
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
      clientVpnEndpointId: pulumi.decodeInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetNetworkCidr: pulumi.decodeInput(
        map['targetNetworkCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
