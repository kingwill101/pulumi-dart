// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_security_policy_security_policies_firewall.dart';

class const FrontdoorSecurityPolicySecurityPolicies({
  /// A `firewall` block as defined below.
  required final pulumi.Input<FrontdoorSecurityPolicySecurityPoliciesFirewall>
  firewall,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewall':
          pulumi.Input.mapInputValue<
            FrontdoorSecurityPolicySecurityPoliciesFirewall,
            Map<String, dynamic>
          >(firewall, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewall: pulumi.decodeObjectInput(
        map['firewall'],
        FrontdoorSecurityPolicySecurityPoliciesFirewall.fromMap,
      ),
    );
  }
}
