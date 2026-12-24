// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'savings_plan_timeouts.dart';

/// Input properties used for looking up and filtering SavingsPlan resources.
class const SavingsPlanState({
  /// The hourly commitment, in USD. This is the amount you commit to pay per hour, regardless of actual usage.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? commitment,

  /// The currency of the Savings Plan (e.g., `USD`).
  final pulumi.Input<String?>? currency,

  /// The description.
  final pulumi.Input<String?>? description,

  /// The EC2 instance family for the Savings Plan (only applicable to EC2 Instance Savings Plans).
  final pulumi.Input<String?>? ec2InstanceFamily,

  /// The end time of the Savings Plan in RFC3339 format.
  final pulumi.Input<String?>? end,

  /// The ID of the offering.
  final pulumi.Input<String?>? offeringId,

  /// The payment option for the Savings Plan (e.g., `All Upfront`, `Partial Upfront`, `No Upfront`).
  final pulumi.Input<String?>? paymentOption,

  /// The product types.
  final pulumi.Input<List<String>?>? productTypes,

  /// The time at which to purchase the Savings Plan, in UTC format (`YYYY-MM-DDTHH:MM:SSZ`). If not specified, the plan is purchased immediately. Plans with a future purchase time are placed in `queued` state and can be deleted before they become active.
  final pulumi.Input<String?>? purchaseTime,

  /// The recurring payment amount.
  final pulumi.Input<String?>? recurringPaymentAmount,

  /// The AWS Region.
  final pulumi.Input<String?>? region,

  /// The recurring payment amount.
  final pulumi.Input<String?>? returnableUntil,

  /// The ARN of the Savings Plan.
  final pulumi.Input<String?>? savingsPlanArn,

  /// The ID of the Savings Plan.
  final pulumi.Input<String?>? savingsPlanId,

  /// The unique ID of a Savings Plan offering. You can find available offerings using the `aws savingsplans describe-savings-plans-offerings` CLI command.
  final pulumi.Input<String?>? savingsPlanOfferingId,

  /// The type of Savings Plan (e.g., `Compute`, `EC2Instance`).
  final pulumi.Input<String?>? savingsPlanType,

  /// The start time of the Savings Plan in RFC3339 format.
  final pulumi.Input<String?>? start,

  /// The current state of the Savings Plan (e.g., `active`, `queued`, `retired`).
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The duration of the term, in seconds.
  final pulumi.Input<int?>? termDurationInSeconds,
  final pulumi.Input<SavingsPlanTimeouts?>? timeouts,

  /// The up-front payment amount. Required for offerings with an `All Upfront` or `Partial Upfront` payment option. Must be omitted for `No Upfront` offerings.
  final pulumi.Input<String?>? upfrontPaymentAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitment': ?commitment,
      'currency': ?currency,
      'description': ?description,
      'ec2InstanceFamily': ?ec2InstanceFamily,
      'end': ?end,
      'offeringId': ?offeringId,
      'paymentOption': ?paymentOption,
      'productTypes': ?productTypes,
      'purchaseTime': ?purchaseTime,
      'recurringPaymentAmount': ?recurringPaymentAmount,
      'region': ?region,
      'returnableUntil': ?returnableUntil,
      'savingsPlanArn': ?savingsPlanArn,
      'savingsPlanId': ?savingsPlanId,
      'savingsPlanOfferingId': ?savingsPlanOfferingId,
      'savingsPlanType': ?savingsPlanType,
      'start': ?start,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'termDurationInSeconds': ?termDurationInSeconds,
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
      commitment: pulumi.decodeOptionalInput(
        map['commitment'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ec2InstanceFamily: pulumi.decodeOptionalInput(
        map['ec2InstanceFamily'],
        pulumi.decodeString,
      ),
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      offeringId: pulumi.decodeOptionalInput(
        map['offeringId'],
        pulumi.decodeString,
      ),
      paymentOption: pulumi.decodeOptionalInput(
        map['paymentOption'],
        pulumi.decodeString,
      ),
      productTypes: pulumi.decodeOptionalInput(
        map['productTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      purchaseTime: pulumi.decodeOptionalInput(
        map['purchaseTime'],
        pulumi.decodeString,
      ),
      recurringPaymentAmount: pulumi.decodeOptionalInput(
        map['recurringPaymentAmount'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      returnableUntil: pulumi.decodeOptionalInput(
        map['returnableUntil'],
        pulumi.decodeString,
      ),
      savingsPlanArn: pulumi.decodeOptionalInput(
        map['savingsPlanArn'],
        pulumi.decodeString,
      ),
      savingsPlanId: pulumi.decodeOptionalInput(
        map['savingsPlanId'],
        pulumi.decodeString,
      ),
      savingsPlanOfferingId: pulumi.decodeOptionalInput(
        map['savingsPlanOfferingId'],
        pulumi.decodeString,
      ),
      savingsPlanType: pulumi.decodeOptionalInput(
        map['savingsPlanType'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      termDurationInSeconds: pulumi.decodeOptionalInput(
        map['termDurationInSeconds'],
        pulumi.decodeInt,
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
