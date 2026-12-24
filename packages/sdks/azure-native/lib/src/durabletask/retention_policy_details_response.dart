// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a retention policy
class const RetentionPolicyDetailsResponse({
  /// The orchestration state to which this policy applies. If omitted, the policy applies to all purgeable orchestration states.
  final pulumi.Input<String?>? orchestrationState,

  /// The retention period in days after which the orchestration will be purged automatically
  required final pulumi.Input<int> retentionPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orchestrationState': ?orchestrationState,
      'retentionPeriodInDays': retentionPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orchestrationState: pulumi.decodeOptionalInput(
        map['orchestrationState'],
        pulumi.decodeString,
      ),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
