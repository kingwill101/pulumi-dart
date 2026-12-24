// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMonitorPlan({
  /// Different billing cycles.
  required final pulumi.Input<String> billingCycle,

  /// Date when plan was applied.
  required final pulumi.Input<String> effectiveDate,

  /// Plan id as published by Dynatrace.
  required final pulumi.Input<String> plan,

  /// Different usage type.
  required final pulumi.Input<String> usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCycle': billingCycle,
      'effectiveDate': effectiveDate,
      'plan': plan,
      'usageType': usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingCycle: pulumi.decodeInput(
        map['billingCycle'],
        pulumi.decodeString,
      ),
      effectiveDate: pulumi.decodeInput(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeInput(map['plan'], pulumi.decodeString),
      usageType: pulumi.decodeInput(map['usageType'], pulumi.decodeString),
    );
  }
}
