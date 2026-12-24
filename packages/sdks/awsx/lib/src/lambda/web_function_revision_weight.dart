// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebFunctionRevisionWeight({
  /// ID of a published revision of the endpoint's function.
  required final pulumi.Input<String> revisionId,

  /// Integer percentage of traffic to send to this revision.
  ///
  /// Default - 100 for a single revision. Required for each entry when splitting traffic.
  final pulumi.Input<double?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revisionId': revisionId, 'weight': ?weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
