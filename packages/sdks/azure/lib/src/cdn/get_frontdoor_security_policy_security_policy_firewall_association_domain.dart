// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorSecurityPolicySecurityPolicyFirewallAssociationDomain({
  /// Is the Front Door Custom Domain or Front Door Endpoint active?
  required final pulumi.Input<bool> active,

  /// The ID of the Front Door Custom Domain or Front Door Endpoint associated with this Front Door Security Policy.
  required final pulumi.Input<String> cdnFrontdoorDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'cdnFrontdoorDomainId': cdnFrontdoorDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      cdnFrontdoorDomainId: pulumi.decodeInput(
        map['cdnFrontdoorDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
