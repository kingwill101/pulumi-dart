// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionEndpointRevisionWeight({
  /// ID of the revision to route traffic to.
  required final pulumi.Input<String> revisionId,

  /// Percentage of traffic for this revision (1-100). With one entry the weight must be 100; with two entries the weights must sum to 100.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revisionId': revisionId, 'weight': weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
