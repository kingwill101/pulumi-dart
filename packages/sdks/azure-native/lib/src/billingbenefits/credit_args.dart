// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment.dart';
import 'credit_breakdown_item.dart';
import 'credit_policies.dart';
import 'credit_reason.dart';
import 'managed_service_identity.dart';
import 'plan.dart';
import 'sku.dart';

/// {@template pulumi_billingbenefits_credit_args_doc}
/// The set of arguments for Credit.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_credit_args_doc}
class const CreditArgs({
  /// Fully-qualified identifier of the billing account where the benefit is applied. Present only for Enterprise Agreement customers.
  final pulumi.Input<String?>? billingAccountResourceId,

  /// Credit line-items/milestones/no-charge services breakdown
  final pulumi.Input<List<CreditBreakdownItem>?>? breakdown,

  /// The entire investment amount for the credit contract, including currency and amount
  final pulumi.Input<Commitment?>? credit,

  /// Name of the credit
  final pulumi.Input<String?>? creditName,

  /// End DateTime in UTC.
  final pulumi.Input<String?>? endAt,

  /// Managed service identity (system assigned and/or user assigned identities)
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,

  /// Plan for the resource.
  final pulumi.Input<Plan?>? plan,

  /// Credit breakdown item representing a milestone, line-item, or no-charge service
  final pulumi.Input<CreditPolicies?>? policies,

  /// Product UPN for the credit type
  final pulumi.Input<String?>? productCode,

  /// The reason for the credit. Not required if not applicable.
  final pulumi.Input<CreditReason?>? reason,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Fully-qualified resource identifier of the resource. Format: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.BillingBenefits/{benefitType}/{benefitName}.
  final pulumi.Input<String?>? resourceId,

  /// The resource model definition representing SKU
  final pulumi.Input<Sku?>? sku,

  /// Start DateTime.
  final pulumi.Input<String?>? startAt,

  /// Status of the credit
  final pulumi.Input<dynamic>? status,

  /// System identifier
  final pulumi.Input<String?>? systemId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountResourceId': ?billingAccountResourceId,
      'breakdown':
          ?pulumi.Input.mapOptionalInputValue<
            List<CreditBreakdownItem>,
            List<Map<String, dynamic>>
          >(
            breakdown,
            (value) =>
                pulumi.Input.encodeList<
                  CreditBreakdownItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'credit':
          ?pulumi.Input.mapOptionalInputValue<Commitment, Map<String, dynamic>>(
            credit,
            (value) => value.toMap(),
          ),
      'creditName': ?creditName,
      'endAt': ?endAt,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            CreditPolicies,
            Map<String, dynamic>
          >(policies, (value) => value.toMap()),
      'productCode': ?productCode,
      'reason':
          ?pulumi.Input.mapOptionalInputValue<
            CreditReason,
            Map<String, dynamic>
          >(reason, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'startAt': ?startAt,
      'status': ?status,
      'systemId': ?systemId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountResourceId: pulumi.decodeOptionalInput(
        map['billingAccountResourceId'],
        pulumi.decodeString,
      ),
      breakdown: pulumi.decodeOptionalInput(
        map['breakdown'],
        (value) => pulumi.decodeObjectList(value, CreditBreakdownItem.fromMap),
      ),
      credit: pulumi.decodeOptionalObjectInput(
        map['credit'],
        Commitment.fromMap,
      ),
      creditName: pulumi.decodeOptionalInput(
        map['creditName'],
        pulumi.decodeString,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      policies: pulumi.decodeOptionalObjectInput(
        map['policies'],
        CreditPolicies.fromMap,
      ),
      productCode: pulumi.decodeOptionalInput(
        map['productCode'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeOptionalObjectInput(
        map['reason'],
        CreditReason.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
