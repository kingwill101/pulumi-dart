// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorSecurityPolicySecurityPoliciesFirewallAssociationDomain({
  /// Whether the Front Door Custom Domain or Front Door Endpoint is active.
  final pulumi.Input<bool?>? active,

  /// The Resource Id of the **Front Door Custom Domain** or **Front Door Endpoint** that should be bound to this Front Door Security Policy.
  required final pulumi.Input<String> cdnFrontdoorDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'cdnFrontdoorDomainId': cdnFrontdoorDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      cdnFrontdoorDomainId: pulumi.decodeInput(
        map['cdnFrontdoorDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
