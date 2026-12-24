// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contributor_conditional_credit_milestone_response.dart';

/// Properties for contributor conditional credit.
class const ContributorConditionalCreditPropertiesResponse({
  /// Fully-qualified identifier of the benefit under applicable benefit list.
  required final pulumi.Input<String> benefitResourceId,

  /// The billing account resource ID
  final pulumi.Input<String?>? billingAccountResourceId,

  /// Display name for the conditional credit
  final pulumi.Input<String?>? displayName,

  /// End date of the conditional credit (derived from last milestone)
  final pulumi.Input<String?>? endAt,

  /// Type of conditional credit entity
  /// Expected value is 'Contributor'.
  required final pulumi.Input<String> entityType,

  /// List of milestones copied from primary conditional credit (excludes award details)
  required final pulumi.Input<
    List<ContributorConditionalCreditMilestoneResponse>
  >
  milestones,

  /// Fully-qualified billing account resource identifier of the primary CACO. Format must be Azure Resource ID: /providers/Microsoft.Billing/billingAccounts/{acctId:orgId}.
  final pulumi.Input<String?>? primaryBillingAccountResourceId,

  /// Resource ID of the primary conditional credit (required for contributors)
  final pulumi.Input<String?>? primaryResourceId,

  /// Product code for the conditional credit
  final pulumi.Input<String?>? productCode,

  /// The provisioning state of the resource
  required final pulumi.Input<String> provisioningState,

  /// Fully-qualified resource identifier of the resource. Format: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.BillingBenefits/{benefitType}/{benefitName}.
  final pulumi.Input<String?>? resourceId,

  /// Start date of the conditional credit
  final pulumi.Input<String?>? startAt,

  /// The status of the conditional credit
  final pulumi.Input<String?>? status,

  /// System identifier shared between primary and contributor conditional credits representing the same conditional credit program
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'benefitResourceId': benefitResourceId,
      'billingAccountResourceId': ?billingAccountResourceId,
      'displayName': ?displayName,
      'endAt': ?endAt,
      'entityType': entityType,
      'milestones':
          pulumi.Input.mapInputValue<
            List<ContributorConditionalCreditMilestoneResponse>,
            List<Map<String, dynamic>>
          >(
            milestones,
            (value) =>
                pulumi.Input.encodeList<
                  ContributorConditionalCreditMilestoneResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryBillingAccountResourceId': ?primaryBillingAccountResourceId,
      'primaryResourceId': ?primaryResourceId,
      'productCode': ?productCode,
      'provisioningState': provisioningState,
      'resourceId': ?resourceId,
      'startAt': ?startAt,
      'status': ?status,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      benefitResourceId: pulumi.decodeInput(
        map['benefitResourceId'],
        pulumi.decodeString,
      ),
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
      milestones: pulumi.decodeInput(
        map['milestones'],
        (value) => pulumi.decodeObjectList(
          value,
          ContributorConditionalCreditMilestoneResponse.fromMap,
        ),
      ),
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
