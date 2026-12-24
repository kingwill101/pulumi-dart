// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_security_policy_security_policies.dart';

/// {@template pulumi_cdn_frontdoor_security_policy_frontdoor_security_policy_args_doc}
/// The set of arguments for FrontdoorSecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_security_policy_frontdoor_security_policy_args_doc}
class const FrontdoorSecurityPolicyArgs({
  /// The Front Door Profile Resource Id that is linked to this Front Door Security Policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cdnFrontdoorProfileId,

  /// The name which should be used for this Front Door Security Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `securityPolicies` block as defined below.
  required final pulumi.Input<FrontdoorSecurityPolicySecurityPolicies>
  securityPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': cdnFrontdoorProfileId,
      'name': ?name,
      'securityPolicies':
          pulumi.Input.mapInputValue<
            FrontdoorSecurityPolicySecurityPolicies,
            Map<String, dynamic>
          >(securityPolicies, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      securityPolicies: pulumi.decodeObjectInput(
        map['securityPolicies'],
        FrontdoorSecurityPolicySecurityPolicies.fromMap,
      ),
    );
  }
}
