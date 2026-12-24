// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthorizationToken.
class const GetAuthorizationTokenResult({
  /// Temporary authorization token.
  final String? authorizationToken,
  final String? domain,
  final String? domainOwner,
  final int? durationSeconds,

  /// Time in UTC RFC3339 format when the authorization token expires.
  final String? expiration,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationToken': ?authorizationToken,
      'domain': ?domain,
      'domainOwner': ?domainOwner,
      'durationSeconds': ?durationSeconds,
      'expiration': ?expiration,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationToken: pulumi.decodeOptional(
        map['authorizationToken'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      domainOwner: pulumi.decodeOptional(
        map['domainOwner'],
        pulumi.decodeString,
      ),
      durationSeconds: pulumi.decodeOptional(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
