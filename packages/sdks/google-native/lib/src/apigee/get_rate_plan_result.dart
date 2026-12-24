// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_rate_range_response.dart';
import 'google_cloud_apigee_v1_revenue_share_range_response.dart';
import 'google_type_money_response.dart';

/// Result data returned by getRatePlan.
class const GetRatePlanResult({
  /// Name of the API product that the rate plan is associated with.
  final String? apiproduct,

  /// Frequency at which the customer will be billed.
  final String? billingPeriod,

  /// API call volume ranges and the fees charged when the total number of API calls is within a given range. The method used to calculate the final fee depends on the selected pricing model. For example, if the pricing model is `STAIRSTEP` and the ranges are defined as follows: ``` { "start": 1, "end": 100, "fee": 75 }, { "start": 101, "end": 200, "fee": 100 }, } ``` Then the following fees would be charged based on the total number of API calls (assuming the currency selected is `USD`): * 1 call costs $75 * 50 calls cost $75 * 150 calls cost $100 The number of API calls cannot exceed 200.
  final List<GoogleCloudApigeeV1RateRangeResponse>? consumptionPricingRates,

  /// Pricing model used for consumption-based charges.
  final String? consumptionPricingType,

  /// Time that the rate plan was created in milliseconds since epoch.
  final String? createdAt,

  /// Currency to be used for billing. Consists of a three-letter code as defined by the [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) standard.
  final String? currencyCode,

  /// Description of the rate plan.
  final String? description,

  /// Display name of the rate plan.
  final String? displayName,

  /// Time when the rate plan will expire in milliseconds since epoch. Set to 0 or `null` to indicate that the rate plan should never expire.
  final String? endTime,

  /// Frequency at which the fixed fee is charged.
  final int? fixedFeeFrequency,

  /// Fixed amount that is charged at a defined interval and billed in advance of use of the API product. The fee will be prorated for the first billing period.
  final GoogleTypeMoneyResponse? fixedRecurringFee,

  /// Time the rate plan was last modified in milliseconds since epoch.
  final String? lastModifiedAt,

  /// Name of the rate plan.
  final String? name,

  /// DEPRECATED: This field is no longer supported and will eventually be removed when Apigee Hybrid 1.5/1.6 is no longer supported. Instead, use the `billingType` field inside `DeveloperMonetizationConfig` resource. Flag that specifies the billing account type, prepaid or postpaid.
  final String? paymentFundingModel,

  /// Details of the revenue sharing model.
  final List<GoogleCloudApigeeV1RevenueShareRangeResponse>? revenueShareRates,

  /// Method used to calculate the revenue that is shared with developers.
  final String? revenueShareType,

  /// Initial, one-time fee paid when purchasing the API product.
  final GoogleTypeMoneyResponse? setupFee,

  /// Time when the rate plan becomes active in milliseconds since epoch.
  final String? startTime,

  /// Current state of the rate plan (draft or published).
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiproduct': ?apiproduct,
      'billingPeriod': ?billingPeriod,
      'consumptionPricingRates': ?switch (consumptionPricingRates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1RateRangeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consumptionPricingType': ?consumptionPricingType,
      'createdAt': ?createdAt,
      'currencyCode': ?currencyCode,
      'description': ?description,
      'displayName': ?displayName,
      'endTime': ?endTime,
      'fixedFeeFrequency': ?fixedFeeFrequency,
      'fixedRecurringFee': ?fixedRecurringFee?.toMap(),
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'paymentFundingModel': ?paymentFundingModel,
      'revenueShareRates': ?switch (revenueShareRates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1RevenueShareRangeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'revenueShareType': ?revenueShareType,
      'setupFee': ?setupFee?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeOptional(map['apiproduct'], pulumi.decodeString),
      billingPeriod: pulumi.decodeOptional(
        map['billingPeriod'],
        pulumi.decodeString,
      ),
      consumptionPricingRates: pulumi.decodeOptional(
        map['consumptionPricingRates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1RateRangeResponse.fromMap,
        ),
      ),
      consumptionPricingType: pulumi.decodeOptional(
        map['consumptionPricingType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      currencyCode: pulumi.decodeOptional(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      fixedFeeFrequency: pulumi.decodeOptional(
        map['fixedFeeFrequency'],
        pulumi.decodeInt,
      ),
      fixedRecurringFee: pulumi.decodeNullableObject(
        map['fixedRecurringFee'],
        GoogleTypeMoneyResponse.fromMap,
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      paymentFundingModel: pulumi.decodeOptional(
        map['paymentFundingModel'],
        pulumi.decodeString,
      ),
      revenueShareRates: pulumi.decodeOptional(
        map['revenueShareRates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1RevenueShareRangeResponse.fromMap,
        ),
      ),
      revenueShareType: pulumi.decodeOptional(
        map['revenueShareType'],
        pulumi.decodeString,
      ),
      setupFee: pulumi.decodeNullableObject(
        map['setupFee'],
        GoogleTypeMoneyResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
