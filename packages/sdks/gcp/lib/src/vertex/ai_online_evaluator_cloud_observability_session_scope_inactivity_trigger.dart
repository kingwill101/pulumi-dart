// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiOnlineEvaluatorCloudObservabilitySessionScopeInactivityTrigger({
  /// The amount of time that must pass with no new traces before a
  /// session is considered ready for evaluation. Must be a positive
  /// duration no greater than 7 days (604800 seconds), e.g. "3600s".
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
