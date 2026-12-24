// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PartnerConfigurationPartnerAuthorization({
  /// Expiration time of the partner authorization. Value should be in RFC 3339 format in UTC time zone, for example: "2025-02-04T00:00:00Z".
  ///
  /// &gt; **Note:** If the time from `authorizationExpirationTimeInUtc` expires, any request from this partner to create, update or delete resources in the subscriber's context will fail. If not specified, the authorization will expire after `defaultMaximumExpirationTimeInDays`.
  final pulumi.Input<String?>? authorizationExpirationTimeInUtc,

  /// The partner name.
  required final pulumi.Input<String> partnerName,

  /// The immutable id of the corresponding partner registration.
  required final pulumi.Input<String> partnerRegistrationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationExpirationTimeInUtc': ?authorizationExpirationTimeInUtc,
      'partnerName': partnerName,
      'partnerRegistrationId': partnerRegistrationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationExpirationTimeInUtc: pulumi.decodeOptionalInput(
        map['authorizationExpirationTimeInUtc'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeInput(map['partnerName'], pulumi.decodeString),
      partnerRegistrationId: pulumi.decodeInput(
        map['partnerRegistrationId'],
        pulumi.decodeString,
      ),
    );
  }
}
