// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFrontdoorRuleSet.
class const GetFrontdoorRuleSetResult({
  /// The ID of the Front Door Profile within which this Front Door Rule Set exists.
  final String? cdnFrontdoorProfileId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? profileName,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'id': ?id,
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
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
    );
  }
}
