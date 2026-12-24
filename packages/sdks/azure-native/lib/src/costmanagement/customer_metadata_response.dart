// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The customer billing metadata
class const CustomerMetadataResponse({
  /// Customer billing account id
  required final pulumi.Input<String> billingAccountId,

  /// Customer billing profile id
  required final pulumi.Input<String> billingProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'billingProfileId': billingProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      billingProfileId: pulumi.decodeInput(
        map['billingProfileId'],
        pulumi.decodeString,
      ),
    );
  }
}
