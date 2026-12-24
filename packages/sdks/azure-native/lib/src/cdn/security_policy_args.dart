// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_web_application_firewall_parameters.dart';

/// {@template pulumi_cdn_security_policy_args_doc}
/// The set of arguments for SecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_security_policy_args_doc}
class const SecurityPolicyArgs({
  /// object which contains security policy parameters
  final pulumi.Input<SecurityPolicyWebApplicationFirewallParameters?>?
  parameters,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the security policy under the profile.
  final pulumi.Input<String?>? securityPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyWebApplicationFirewallParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'securityPolicyName': ?securityPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        SecurityPolicyWebApplicationFirewallParameters.fromMap,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicyName: pulumi.decodeOptionalInput(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
