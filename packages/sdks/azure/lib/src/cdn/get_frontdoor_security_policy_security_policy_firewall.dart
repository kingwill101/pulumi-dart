// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_security_policy_security_policy_firewall_association.dart';

class const GetFrontdoorSecurityPolicySecurityPolicyFirewall({
  /// An `association` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociation>
  >
  associations,

  /// The ID of the Front Door Firewall Policy associated with this Front Door Security Policy.
  required final pulumi.Input<String> cdnFrontdoorFirewallPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociation>,
            List<Map<String, dynamic>>
          >(
            associations,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cdnFrontdoorFirewallPolicyId': cdnFrontdoorFirewallPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeInput(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociation.fromMap,
        ),
      ),
      cdnFrontdoorFirewallPolicyId: pulumi.decodeInput(
        map['cdnFrontdoorFirewallPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
