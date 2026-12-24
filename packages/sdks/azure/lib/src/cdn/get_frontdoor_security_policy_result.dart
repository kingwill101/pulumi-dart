// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_security_policy_security_policy.dart';

/// Result data returned by getFrontdoorSecurityPolicy.
class const GetFrontdoorSecurityPolicyResult({
  /// The ID of the Front Door Profile associated with this Front Door Security Policy.
  final String? cdnFrontdoorProfileId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? profileName,
  final String? resourceGroupName,

  /// A `securityPolicies` block as defined below.
  final List<GetFrontdoorSecurityPolicySecurityPolicy>? securityPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'id': ?id,
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
      'securityPolicies': ?switch (securityPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorSecurityPolicySecurityPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptional(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicies: pulumi.decodeOptional(
        map['securityPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorSecurityPolicySecurityPolicy.fromMap,
        ),
      ),
    );
  }
}
