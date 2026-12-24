// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing plan information.
class const PlanDataResponse({
  /// different billing cycles like MONTHLY/WEEKLY
  required final pulumi.Input<String> billingCycle,

  /// date when plan was applied
  required final pulumi.Input<String> effectiveDate,

  /// plan id as published by Liftr.PAN
  required final pulumi.Input<String> planId,

  /// different usage type like PAYG/COMMITTED
  final pulumi.Input<String?>? usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCycle': billingCycle,
      'effectiveDate': effectiveDate,
      'planId': planId,
      'usageType': ?usageType,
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
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      usageType: pulumi.decodeOptionalInput(
        map['usageType'],
        pulumi.decodeString,
      ),
    );
  }
}
