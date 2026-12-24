// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_frontdoor_security_policy_get_frontdoor_security_policy_args_doc}
/// Arguments for getFrontdoorSecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_frontdoor_security_policy_get_frontdoor_security_policy_args_doc}
class const GetFrontdoorSecurityPolicyArgs({
  /// The name of the Front Door Security Policy.
  required final pulumi.Input<String> name,

  /// The name of the Front Door Profile.
  required final pulumi.Input<String> profileName,

  /// The name of the Resource Group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
