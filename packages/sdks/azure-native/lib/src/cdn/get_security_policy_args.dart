// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_security_policy_args_doc}
/// Arguments for getSecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_security_policy_args_doc}
class const GetSecurityPolicyArgs({
  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the security policy under the profile.
  required final pulumi.Input<String> securityPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'securityPolicyName': securityPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicyName: pulumi.decodeInput(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
