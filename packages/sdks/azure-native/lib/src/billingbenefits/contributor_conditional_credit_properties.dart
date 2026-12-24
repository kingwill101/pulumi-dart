// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for contributor conditional credit.
class const ContributorConditionalCreditProperties({
  /// The billing account resource ID
  final pulumi.Input<String?>? billingAccountResourceId,

  /// Display name for the conditional credit
  final pulumi.Input<String?>? displayName,

  /// End date of the conditional credit (derived from last milestone)
  final pulumi.Input<String?>? endAt,

  /// Type of conditional credit entity
  /// Expected value is 'Contributor'.
  required final pulumi.Input<String> entityType,

  /// Fully-qualified billing account resource identifier of the primary CACO. Format must be Azure Resource ID: /providers/Microsoft.Billing/billingAccounts/{acctId:orgId}.
  final pulumi.Input<String?>? primaryBillingAccountResourceId,

  /// Resource ID of the primary conditional credit (required for contributors)
  final pulumi.Input<String?>? primaryResourceId,

  /// Product code for the conditional credit
  final pulumi.Input<String?>? productCode,

  /// Fully-qualified resource identifier of the resource. Format: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.BillingBenefits/{benefitType}/{benefitName}.
  final pulumi.Input<String?>? resourceId,

  /// Start date of the conditional credit
  final pulumi.Input<String?>? startAt,

  /// The status of the conditional credit
  final pulumi.Input<dynamic>? status,

  /// System identifier shared between primary and contributor conditional credits representing the same conditional credit program
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountResourceId': ?billingAccountResourceId,
      'displayName': ?displayName,
      'endAt': ?endAt,
      'entityType': entityType,
      'primaryBillingAccountResourceId': ?primaryBillingAccountResourceId,
      'primaryResourceId': ?primaryResourceId,
      'productCode': ?productCode,
      'resourceId': ?resourceId,
      'startAt': ?startAt,
      'status': ?status,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountResourceId: pulumi.decodeOptionalInput(
        map['billingAccountResourceId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      primaryBillingAccountResourceId: pulumi.decodeOptionalInput(
        map['primaryBillingAccountResourceId'],
        pulumi.decodeString,
      ),
      primaryResourceId: pulumi.decodeOptionalInput(
        map['primaryResourceId'],
        pulumi.decodeString,
      ),
      productCode: pulumi.decodeOptionalInput(
        map['productCode'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
