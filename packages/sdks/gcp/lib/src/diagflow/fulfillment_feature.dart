// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FulfillmentFeature({
  /// The type of the feature that enabled for fulfillment.
  /// * SMALLTALK: Fulfillment is enabled for SmallTalk.
  /// Possible values are: `SMALLTALK`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
