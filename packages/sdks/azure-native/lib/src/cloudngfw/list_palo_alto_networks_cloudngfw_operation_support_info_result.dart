// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listPaloAltoNetworksCloudngfwOperationSupportInfo.
class const ListPaloAltoNetworksCloudngfwOperationSupportInfoResult({
  /// Support account associated with given resource
  final String? accountId,

  /// account registered in Customer Support Portal
  final String? accountRegistrationStatus,

  /// credits purchased, unit per hour
  final int? credits,

  /// date in format yyyy-mm-dd
  final String? endDateForCredits,

  /// Product usage is in free trial period
  final String? freeTrial,

  /// Free trial credit remaining
  final int? freeTrialCreditLeft,

  /// Free trial days remaining
  final int? freeTrialDaysLeft,

  /// URL for paloaltonetworks live community
  final String? helpURL,

  /// URL for Strata Cloud Manager
  final String? hubUrl,

  /// monthly credit is computed as credits * days in calendar month
  final int? monthlyCreditLeft,

  /// product Serial associated with given resource
  final String? productSerial,

  /// product SKU associated with given resource
  final String? productSku,

  /// URL for registering product in paloaltonetworks Customer Service Portal
  final String? registerURL,

  /// date in format yyyy-mm-dd
  final String? startDateForCredits,

  /// URL for paloaltonetworks Customer Service Portal
  final String? supportURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountRegistrationStatus': ?accountRegistrationStatus,
      'credits': ?credits,
      'endDateForCredits': ?endDateForCredits,
      'freeTrial': ?freeTrial,
      'freeTrialCreditLeft': ?freeTrialCreditLeft,
      'freeTrialDaysLeft': ?freeTrialDaysLeft,
      'helpURL': ?helpURL,
      'hubUrl': ?hubUrl,
      'monthlyCreditLeft': ?monthlyCreditLeft,
      'productSerial': ?productSerial,
      'productSku': ?productSku,
      'registerURL': ?registerURL,
      'startDateForCredits': ?startDateForCredits,
      'supportURL': ?supportURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountRegistrationStatus: pulumi.decodeOptional(
        map['accountRegistrationStatus'],
        pulumi.decodeString,
      ),
      credits: pulumi.decodeOptional(map['credits'], pulumi.decodeInt),
      endDateForCredits: pulumi.decodeOptional(
        map['endDateForCredits'],
        pulumi.decodeString,
      ),
      freeTrial: pulumi.decodeOptional(map['freeTrial'], pulumi.decodeString),
      freeTrialCreditLeft: pulumi.decodeOptional(
        map['freeTrialCreditLeft'],
        pulumi.decodeInt,
      ),
      freeTrialDaysLeft: pulumi.decodeOptional(
        map['freeTrialDaysLeft'],
        pulumi.decodeInt,
      ),
      helpURL: pulumi.decodeOptional(map['helpURL'], pulumi.decodeString),
      hubUrl: pulumi.decodeOptional(map['hubUrl'], pulumi.decodeString),
      monthlyCreditLeft: pulumi.decodeOptional(
        map['monthlyCreditLeft'],
        pulumi.decodeInt,
      ),
      productSerial: pulumi.decodeOptional(
        map['productSerial'],
        pulumi.decodeString,
      ),
      productSku: pulumi.decodeOptional(map['productSku'], pulumi.decodeString),
      registerURL: pulumi.decodeOptional(
        map['registerURL'],
        pulumi.decodeString,
      ),
      startDateForCredits: pulumi.decodeOptional(
        map['startDateForCredits'],
        pulumi.decodeString,
      ),
      supportURL: pulumi.decodeOptional(map['supportURL'], pulumi.decodeString),
    );
  }
}
