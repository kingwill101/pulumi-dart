// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorPlan({
  /// Specifies the billing cycles. Possible values are `MONTHLY`, `WEEKLY` and `YEARLY`. Defaults to `MONTHLY`. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? billingCycle,

  /// Specifies the date when plan was applied. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> effectiveDate,

  /// Specifies the plan id published by NewRelic. The only possible value is `newrelic-pay-as-you-go-free-live`. Defaults to `newrelic-pay-as-you-go-free-live`. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? planId,

  /// Specifies the usage type. Possible values are `COMMITTED` and `PAYG`. Defaults to `PAYG`. Changing this forces a new Azure Native New Relic Monitor to be created.
  final pulumi.Input<String?>? usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCycle': ?billingCycle,
      'effectiveDate': effectiveDate,
      'planId': ?planId,
      'usageType': ?usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingCycle: pulumi.decodeOptionalInput(
        map['billingCycle'],
        pulumi.decodeString,
      ),
      effectiveDate: pulumi.decodeInput(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      usageType: pulumi.decodeOptionalInput(
        map['usageType'],
        pulumi.decodeString,
      ),
    );
  }
}
