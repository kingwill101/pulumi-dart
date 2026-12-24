// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listSaasSubscriptionLevelAccessToken.
class const ListSaasSubscriptionLevelAccessTokenResult({
  /// The Publisher Offer Base Uri
  final String? publisherOfferBaseUri,

  /// The generated token
  final String? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publisherOfferBaseUri': ?publisherOfferBaseUri,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publisherOfferBaseUri: pulumi.decodeOptional(
        map['publisherOfferBaseUri'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
