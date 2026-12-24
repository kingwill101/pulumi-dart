// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessOfferResponse({
  /// [Required] The name of the Serverless Offer
  required final pulumi.Input<String> offerName,

  /// [Required] Publisher name of the Serverless Offer
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offerName': offerName, 'publisher': publisher};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerName: pulumi.decodeInput(map['offerName'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
