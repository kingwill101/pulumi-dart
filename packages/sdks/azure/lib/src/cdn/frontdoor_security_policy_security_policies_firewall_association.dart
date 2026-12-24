// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_security_policy_security_policies_firewall_association_domain.dart';

class const FrontdoorSecurityPolicySecurityPoliciesFirewallAssociation({
  /// One or more `domain` blocks as defined below.
  ///
  /// &gt; **Note:** The number of `domain` blocks that may be included in the configuration varies depending on the `skuName` field of the linked Front Door Profile. The `Standard_AzureFrontDoor` sku may contain up to 100 `domain` blocks and a `Premium_AzureFrontDoor` sku may contain up to 500 `domain` blocks.
  required final pulumi.Input<
    List<FrontdoorSecurityPolicySecurityPoliciesFirewallAssociationDomain>
  >
  domains,

  /// The list of paths to match for this firewall policy. The only possible value is `/*`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> patternsToMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<
              FrontdoorSecurityPolicySecurityPoliciesFirewallAssociationDomain
            >,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorSecurityPolicySecurityPoliciesFirewallAssociationDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patternsToMatch': patternsToMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorSecurityPolicySecurityPoliciesFirewallAssociationDomain
              .fromMap,
        ),
      ),
      patternsToMatch: pulumi.decodeInput(
        map['patternsToMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
