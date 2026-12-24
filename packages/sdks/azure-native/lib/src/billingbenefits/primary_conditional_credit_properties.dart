// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_credit_milestone.dart';

/// Properties for primary conditional credit.
class const PrimaryConditionalCreditProperties({
  /// Whether this conditional credit allows contributor billing accounts
  final pulumi.Input<dynamic>? allowContributors,

  /// The billing account resource ID
  final pulumi.Input<String?>? billingAccountResourceId,

  /// Display name for the conditional credit
  final pulumi.Input<String?>? displayName,

  /// End date of the conditional credit (derived from last milestone)
  final pulumi.Input<String?>? endAt,

  /// Type of conditional credit entity
  /// Expected value is 'Primary'.
  required final pulumi.Input<String> entityType,

  /// List of milestones for this conditional credit (must include awards)
  final pulumi.Input<List<ConditionalCreditMilestone>?>? milestones,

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
      'allowContributors': ?allowContributors,
      'billingAccountResourceId': ?billingAccountResourceId,
      'displayName': ?displayName,
      'endAt': ?endAt,
      'entityType': entityType,
      'milestones':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionalCreditMilestone>,
            List<Map<String, dynamic>>
          >(
            milestones,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionalCreditMilestone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productCode': ?productCode,
      'resourceId': ?resourceId,
      'startAt': ?startAt,
      'status': ?status,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowContributors: pulumi.decodeOptionalInput(
        map['allowContributors'],
        (value) => value,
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
      milestones: pulumi.decodeOptionalInput(
        map['milestones'],
        (value) =>
            pulumi.decodeObjectList(value, ConditionalCreditMilestone.fromMap),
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
