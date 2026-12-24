// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorPlan({
  /// Different billing cycles. Possible values are `MONTHLY`, `WEEKLY` and `YEARLY`.
  final pulumi.Input<String?>? billingCycle,

  /// Date when plan was applied.
  final pulumi.Input<String?>? effectiveDate,

  /// Plan id as published by Dynatrace.
  required final pulumi.Input<String> plan,

  /// Different usage type. Possible values are `PAYG` and `COMMITTED`.
  final pulumi.Input<String?>? usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCycle': ?billingCycle,
      'effectiveDate': ?effectiveDate,
      'plan': plan,
      'usageType': ?usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingCycle: pulumi.decodeOptionalInput(
        map['billingCycle'],
        pulumi.decodeString,
      ),
      effectiveDate: pulumi.decodeOptionalInput(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeInput(map['plan'], pulumi.decodeString),
      usageType: pulumi.decodeOptionalInput(
        map['usageType'],
        pulumi.decodeString,
      ),
    );
  }
}
