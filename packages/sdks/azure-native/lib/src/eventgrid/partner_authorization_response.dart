// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_response.dart';

/// The partner authorization details.
class const PartnerAuthorizationResponse({
  /// The list of authorized partners.
  final pulumi.Input<List<PartnerResponse>?>? authorizedPartnersList,

  /// Time used to validate the authorization expiration time for each authorized partner. If DefaultMaximumExpirationTimeInDays is
  /// not specified, the default is 7 days. Otherwise, allowed values are between 1 and 365 days.
  final pulumi.Input<int?>? defaultMaximumExpirationTimeInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedPartnersList':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartnerResponse>,
            List<Map<String, dynamic>>
          >(
            authorizedPartnersList,
            (value) =>
                pulumi.Input.encodeList<PartnerResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultMaximumExpirationTimeInDays': ?defaultMaximumExpirationTimeInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedPartnersList: pulumi.decodeOptionalInput(
        map['authorizedPartnersList'],
        (value) => pulumi.decodeObjectList(value, PartnerResponse.fromMap),
      ),
      defaultMaximumExpirationTimeInDays: pulumi.decodeOptionalInput(
        map['defaultMaximumExpirationTimeInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
