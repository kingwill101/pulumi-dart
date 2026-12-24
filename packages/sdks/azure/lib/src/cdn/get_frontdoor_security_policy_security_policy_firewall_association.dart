// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_security_policy_security_policy_firewall_association_domain.dart';

class const GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociation({
  /// A `domain` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociationDomain>
  >
  domains,

  /// The paths associated with this firewall policy.
  required final pulumi.Input<List<String>> patternsToMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<
              GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociationDomain
            >,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociationDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patternsToMatches': patternsToMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociationDomain
              .fromMap,
        ),
      ),
      patternsToMatches: pulumi.decodeInput(
        map['patternsToMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
