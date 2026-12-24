// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_secret_secret.dart';

/// Result data returned by getFrontdoorSecret.
class const GetFrontdoorSecretResult({
  /// Specifies the ID of the Front Door Profile within which this Front Door Secret exists.
  final String? cdnFrontdoorProfileId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? profileName,
  final String? resourceGroupName,

  /// A `secret` block as defined below.
  final List<GetFrontdoorSecretSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'id': ?id,
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorSecretSecret,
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
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, GetFrontdoorSecretSecret.fromMap),
      ),
    );
  }
}
