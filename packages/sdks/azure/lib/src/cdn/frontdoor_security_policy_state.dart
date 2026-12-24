// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_security_policy_security_policies.dart';

/// Input properties used for looking up and filtering FrontdoorSecurityPolicy resources.
class const FrontdoorSecurityPolicyState({
  /// The Front Door Profile Resource Id that is linked to this Front Door Security Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? cdnFrontdoorProfileId,

  /// The name which should be used for this Front Door Security Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `securityPolicies` block as defined below.
  final pulumi.Input<FrontdoorSecurityPolicySecurityPolicies?>?
  securityPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'name': ?name,
      'securityPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorSecurityPolicySecurityPolicies,
            Map<String, dynamic>
          >(securityPolicies, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptionalInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      securityPolicies: pulumi.decodeOptionalObjectInput(
        map['securityPolicies'],
        FrontdoorSecurityPolicySecurityPolicies.fromMap,
      ),
    );
  }
}
