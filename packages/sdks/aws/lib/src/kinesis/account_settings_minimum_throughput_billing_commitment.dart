// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountSettingsMinimumThroughputBillingCommitment({
  final pulumi.Input<String?>? earliestAllowedEndAt,
  final pulumi.Input<String?>? endedAt,
  final pulumi.Input<String?>? startedAt,

  /// Desired status of the minimum throughput billing commitment. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> status,
  final pulumi.Input<String?>? statusActual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earliestAllowedEndAt': ?earliestAllowedEndAt,
      'endedAt': ?endedAt,
      'startedAt': ?startedAt,
      'status': status,
      'statusActual': ?statusActual,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliestAllowedEndAt: pulumi.decodeOptionalInput(
        map['earliestAllowedEndAt'],
        pulumi.decodeString,
      ),
      endedAt: pulumi.decodeOptionalInput(map['endedAt'], pulumi.decodeString),
      startedAt: pulumi.decodeOptionalInput(
        map['startedAt'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusActual: pulumi.decodeOptionalInput(
        map['statusActual'],
        pulumi.decodeString,
      ),
    );
  }
}
