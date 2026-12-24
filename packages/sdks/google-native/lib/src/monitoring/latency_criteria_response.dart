// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for a latency threshold SLI.
class const LatencyCriteriaResponse({
  /// Good service is defined to be the count of requests made to this service that return in no more than threshold.
  required final pulumi.Input<String> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threshold': threshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeString),
    );
  }
}
