// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing plan information.
class const PlanData({
  /// different billing cycles like MONTHLY/WEEKLY
  required final pulumi.Input<dynamic> billingCycle,

  /// plan id as published by Liftr.PAN
  required final pulumi.Input<String> planId,

  /// different usage type like PAYG/COMMITTED
  final pulumi.Input<dynamic>? usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCycle': billingCycle,
      'planId': planId,
      'usageType': ?usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingCycle: pulumi.decodeInput(map['billingCycle'], (value) => value),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      usageType: pulumi.decodeOptionalInput(map['usageType'], (value) => value),
    );
  }
}
