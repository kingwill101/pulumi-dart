// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's billing configuration.
class const BucketBilling({
  /// When set to true, Requester Pays is enabled for this bucket.
  final pulumi.Input<bool?>? requesterPays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'requesterPays': ?requesterPays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requesterPays: pulumi.decodeOptionalInput(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
    );
  }
}
