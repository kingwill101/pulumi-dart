// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the partner.
class const PartnerResponse({
  /// Expiration time of the partner authorization. If this timer expires, any request from this partner to create, update or delete resources in subscriber's
  /// context will fail. If specified, the allowed values are between 1 to the value of defaultMaximumExpirationTimeInDays specified in PartnerConfiguration.
  /// If not specified, the default value will be the value of defaultMaximumExpirationTimeInDays specified in PartnerConfiguration or 7 if this value is not specified.
  final pulumi.Input<String?>? authorizationExpirationTimeInUtc,

  /// The partner name.
  final pulumi.Input<String?>? partnerName,

  /// The immutableId of the corresponding partner registration.
  final pulumi.Input<String?>? partnerRegistrationImmutableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationExpirationTimeInUtc': ?authorizationExpirationTimeInUtc,
      'partnerName': ?partnerName,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationExpirationTimeInUtc: pulumi.decodeOptionalInput(
        map['authorizationExpirationTimeInUtc'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeOptionalInput(
        map['partnerName'],
        pulumi.decodeString,
      ),
      partnerRegistrationImmutableId: pulumi.decodeOptionalInput(
        map['partnerRegistrationImmutableId'],
        pulumi.decodeString,
      ),
    );
  }
}
