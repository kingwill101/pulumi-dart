// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordWeightedRoutingPolicy({
  /// A numeric value indicating the relative weight of the record. See http://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html#routing-policy-weighted.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'weight': weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt));
  }
}
