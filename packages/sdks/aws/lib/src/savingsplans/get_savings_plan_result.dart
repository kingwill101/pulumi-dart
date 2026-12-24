// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSavingsPlan.
class const GetSavingsPlanResult({
  /// The hourly commitment amount.
  final String? commitment,

  /// The currency of the Savings Plan.
  final String? currency,
  final String? description,

  /// The EC2 instance family for the Savings Plan.
  final String? ec2InstanceFamily,

  /// The end time of the Savings Plan.
  final String? end,

  /// The ID of the offering.
  final String? offeringId,

  /// The payment option for the Savings Plan.
  final String? paymentOption,
  final List<String>? productTypes,
  final String? purchaseTime,

  /// The recurring payment amount.
  final String? recurringPaymentAmount,

  /// The AWS Region.
  final String? region,
  final String? returnableUntil,

  /// The ARN of the Savings Plan.
  final String? savingsPlanArn,
  final String? savingsPlanId,
  final String? savingsPlanOfferingId,

  /// The type of Savings Plan.
  final String? savingsPlanType,

  /// The start time of the Savings Plan.
  final String? start,

  /// The current state of the Savings Plan.
  final String? state,

  /// A map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The duration of the term, in seconds.
  final int? termDurationInSeconds,

  /// The up-front payment amount.
  final String? upfrontPaymentAmount,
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
      'termDurationInSeconds': ?termDurationInSeconds,
      'upfrontPaymentAmount': ?upfrontPaymentAmount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitment: pulumi.decodeOptional(map['commitment'], pulumi.decodeString),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      ec2InstanceFamily: pulumi.decodeOptional(
        map['ec2InstanceFamily'],
        pulumi.decodeString,
      ),
      end: pulumi.decodeOptional(map['end'], pulumi.decodeString),
      offeringId: pulumi.decodeOptional(map['offeringId'], pulumi.decodeString),
      paymentOption: pulumi.decodeOptional(
        map['paymentOption'],
        pulumi.decodeString,
      ),
      productTypes: pulumi.decodeOptional(
        map['productTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      purchaseTime: pulumi.decodeOptional(
        map['purchaseTime'],
        pulumi.decodeString,
      ),
      recurringPaymentAmount: pulumi.decodeOptional(
        map['recurringPaymentAmount'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      returnableUntil: pulumi.decodeOptional(
        map['returnableUntil'],
        pulumi.decodeString,
      ),
      savingsPlanArn: pulumi.decodeOptional(
        map['savingsPlanArn'],
        pulumi.decodeString,
      ),
      savingsPlanId: pulumi.decodeOptional(
        map['savingsPlanId'],
        pulumi.decodeString,
      ),
      savingsPlanOfferingId: pulumi.decodeOptional(
        map['savingsPlanOfferingId'],
        pulumi.decodeString,
      ),
      savingsPlanType: pulumi.decodeOptional(
        map['savingsPlanType'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeOptional(map['start'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      termDurationInSeconds: pulumi.decodeOptional(
        map['termDurationInSeconds'],
        pulumi.decodeInt,
      ),
      upfrontPaymentAmount: pulumi.decodeOptional(
        map['upfrontPaymentAmount'],
        pulumi.decodeString,
      ),
    );
  }
}
