// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_security_policy_security_policy_firewall.dart';

class const GetFrontdoorSecurityPolicySecurityPolicy({
  /// A `firewall` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorSecurityPolicySecurityPolicyFirewall>
  >
  firewalls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewalls':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorSecurityPolicySecurityPolicyFirewall>,
            List<Map<String, dynamic>>
          >(
            firewalls,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorSecurityPolicySecurityPolicyFirewall,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewalls: pulumi.decodeInput(
        map['firewalls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorSecurityPolicySecurityPolicyFirewall.fromMap,
        ),
      ),
    );
  }
}
