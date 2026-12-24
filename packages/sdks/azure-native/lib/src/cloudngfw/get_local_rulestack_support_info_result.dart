// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLocalRulestackSupportInfo.
class const GetLocalRulestackSupportInfoResult({
  /// Support account associated with given resource
  final String? accountId,

  /// account registered in Customer Support Portal
  final String? accountRegistered,

  /// Product usage is in free trial period
  final String? freeTrial,

  /// Free trial credit remaining
  final int? freeTrialCreditLeft,

  /// Free trial days remaining
  final int? freeTrialDaysLeft,

  /// URL for paloaltonetworks live community
  final String? helpURL,

  /// product Serial associated with given resource
  final String? productSerial,

  /// product SKU associated with given resource
  final String? productSku,

  /// URL for registering product in paloaltonetworks Customer Service Portal
  final String? registerURL,

  /// URL for paloaltonetworks Customer Service Portal
  final String? supportURL,

  /// user domain is supported in Customer Support Portal
  final String? userDomainSupported,

  /// user registered in Customer Support Portal
  final String? userRegistered,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountRegistered': ?accountRegistered,
      'freeTrial': ?freeTrial,
      'freeTrialCreditLeft': ?freeTrialCreditLeft,
      'freeTrialDaysLeft': ?freeTrialDaysLeft,
      'helpURL': ?helpURL,
      'productSerial': ?productSerial,
      'productSku': ?productSku,
      'registerURL': ?registerURL,
      'supportURL': ?supportURL,
      'userDomainSupported': ?userDomainSupported,
      'userRegistered': ?userRegistered,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountRegistered: pulumi.decodeOptional(
        map['accountRegistered'],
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
      productSerial: pulumi.decodeOptional(
        map['productSerial'],
        pulumi.decodeString,
      ),
      productSku: pulumi.decodeOptional(map['productSku'], pulumi.decodeString),
      registerURL: pulumi.decodeOptional(
        map['registerURL'],
        pulumi.decodeString,
      ),
      supportURL: pulumi.decodeOptional(map['supportURL'], pulumi.decodeString),
      userDomainSupported: pulumi.decodeOptional(
        map['userDomainSupported'],
        pulumi.decodeString,
      ),
      userRegistered: pulumi.decodeOptional(
        map['userRegistered'],
        pulumi.decodeString,
      ),
    );
  }
}
