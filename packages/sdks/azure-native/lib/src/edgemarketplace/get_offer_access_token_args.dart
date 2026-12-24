// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edgemarketplace_get_offer_access_token_args_doc}
/// Arguments for getOfferAccessToken.
/// {@endtemplate}
/// {@macro pulumi_edgemarketplace_get_offer_access_token_args_doc}
class const GetOfferAccessTokenArgs({
  /// Id of the offer
  required final pulumi.Input<String> offerId,

  /// The name of the publisher.
  required final pulumi.Input<String> requestId,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerId': offerId,
      'requestId': requestId,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      requestId: pulumi.decodeInput(map['requestId'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
