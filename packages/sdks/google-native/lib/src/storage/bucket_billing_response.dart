// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's billing configuration.
class const BucketBillingResponse({
  /// When set to true, Requester Pays is enabled for this bucket.
  required final pulumi.Input<bool> requesterPays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'requesterPays': requesterPays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requesterPays: pulumi.decodeInput(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
    );
  }
}
