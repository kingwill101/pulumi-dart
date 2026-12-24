// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A telephone number for the Telephony channel
class const TelephonyPhoneNumbersResponse({
  /// The endpoint of ACS.
  final pulumi.Input<String?>? acsEndpoint,

  /// The resource id of ACS.
  final pulumi.Input<String?>? acsResourceId,

  /// The secret of ACS.
  final pulumi.Input<String?>? acsSecret,

  /// The service region of cognitive service.
  final pulumi.Input<String?>? cognitiveServiceRegion,

  /// The resource id of cognitive service.
  final pulumi.Input<String?>? cognitiveServiceResourceId,

  /// The subscription key of cognitive service.
  final pulumi.Input<String?>? cognitiveServiceSubscriptionKey,

  /// The default locale of the phone number.
  final pulumi.Input<String?>? defaultLocale,

  /// The element id.
  final pulumi.Input<String?>? id,

  /// Optional Property that will determine the offering type of the phone.
  final pulumi.Input<String?>? offerType,

  /// The phone number.
  final pulumi.Input<String?>? phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acsEndpoint': ?acsEndpoint,
      'acsResourceId': ?acsResourceId,
      'acsSecret': ?acsSecret,
      'cognitiveServiceRegion': ?cognitiveServiceRegion,
      'cognitiveServiceResourceId': ?cognitiveServiceResourceId,
      'cognitiveServiceSubscriptionKey': ?cognitiveServiceSubscriptionKey,
      'defaultLocale': ?defaultLocale,
      'id': ?id,
      'offerType': ?offerType,
      'phoneNumber': ?phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acsEndpoint: pulumi.decodeOptionalInput(
        map['acsEndpoint'],
        pulumi.decodeString,
      ),
      acsResourceId: pulumi.decodeOptionalInput(
        map['acsResourceId'],
        pulumi.decodeString,
      ),
      acsSecret: pulumi.decodeOptionalInput(
        map['acsSecret'],
        pulumi.decodeString,
      ),
      cognitiveServiceRegion: pulumi.decodeOptionalInput(
        map['cognitiveServiceRegion'],
        pulumi.decodeString,
      ),
      cognitiveServiceResourceId: pulumi.decodeOptionalInput(
        map['cognitiveServiceResourceId'],
        pulumi.decodeString,
      ),
      cognitiveServiceSubscriptionKey: pulumi.decodeOptionalInput(
        map['cognitiveServiceSubscriptionKey'],
        pulumi.decodeString,
      ),
      defaultLocale: pulumi.decodeOptionalInput(
        map['defaultLocale'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      offerType: pulumi.decodeOptionalInput(
        map['offerType'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
