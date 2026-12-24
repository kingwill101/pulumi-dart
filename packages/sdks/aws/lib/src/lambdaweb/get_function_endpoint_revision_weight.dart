// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEndpointRevisionWeight({
  /// ID of the revision traffic is routed to.
  required final pulumi.Input<String> revisionId,

  /// Percentage of traffic served by that revision.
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
