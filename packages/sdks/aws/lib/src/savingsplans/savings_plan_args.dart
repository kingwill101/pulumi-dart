// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'savings_plan_timeouts.dart';

/// {@template pulumi_savingsplans_savings_plan_savings_plan_args_doc}
/// The set of arguments for SavingsPlan.
/// {@endtemplate}
/// {@macro pulumi_savingsplans_savings_plan_savings_plan_args_doc}
class const SavingsPlanArgs({
  /// The hourly commitment, in USD. This is the amount you commit to pay per hour, regardless of actual usage.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> commitment,

  /// The time at which to purchase the Savings Plan, in UTC format (`YYYY-MM-DDTHH:MM:SSZ`). If not specified, the plan is purchased immediately. Plans with a future purchase time are placed in `queued` state and can be deleted before they become active.
  final pulumi.Input<String?>? purchaseTime,

  /// The unique ID of a Savings Plan offering. You can find available offerings using the `aws savingsplans describe-savings-plans-offerings` CLI command.
  required final pulumi.Input<String> savingsPlanOfferingId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<SavingsPlanTimeouts?>? timeouts,

  /// The up-front payment amount. Required for offerings with an `All Upfront` or `Partial Upfront` payment option. Must be omitted for `No Upfront` offerings.
  final pulumi.Input<String?>? upfrontPaymentAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitment': commitment,
      'purchaseTime': ?purchaseTime,
      'savingsPlanOfferingId': savingsPlanOfferingId,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsPlanTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'upfrontPaymentAmount': ?upfrontPaymentAmount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitment: pulumi.decodeInput(map['commitment'], pulumi.decodeString),
      purchaseTime: pulumi.decodeOptionalInput(
        map['purchaseTime'],
        pulumi.decodeString,
      ),
      savingsPlanOfferingId: pulumi.decodeInput(
        map['savingsPlanOfferingId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SavingsPlanTimeouts.fromMap,
      ),
      upfrontPaymentAmount: pulumi.decodeOptionalInput(
        map['upfrontPaymentAmount'],
        pulumi.decodeString,
      ),
    );
  }
}
