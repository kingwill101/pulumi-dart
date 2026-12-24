// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_response.dart';
import 'credit_breakdown_item_response.dart';
import 'credit_policies_response.dart';
import 'credit_reason_response.dart';
import 'managed_service_identity_response.dart';
import 'plan_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCredit.
class const GetCreditResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully-qualified identifier of the billing account where the benefit is applied. Present only for Enterprise Agreement customers.
  final String? billingAccountResourceId,

  /// Fully-qualified identifier of the billing profile where the benefit is applied. Present only for Field-led or Customer-led customers.
  final String? billingProfileResourceId,

  /// Credit line-items/milestones/no-charge services breakdown
  final List<CreditBreakdownItemResponse>? breakdown,

  /// The entire investment amount for the credit contract, including currency and amount
  final CommitmentResponse? credit,

  /// Fully-qualified identifier of the customer where the savings plan is applied. Present only for Partner-led customers. Format is /providers/Microsoft.Billing/billingAccounts/{acctId:orgId}
  final String? customerId,

  /// End DateTime in UTC.
  final String? endAt,

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed service identity (system assigned and/or user assigned identities)
  final ManagedServiceIdentityResponse? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final String? managedBy,

  /// The name of the resource
  final String? name,

  /// Plan for the resource.
  final PlanResponse? plan,

  /// Credit breakdown item representing a milestone, line-item, or no-charge service
  final CreditPoliciesResponse? policies,

  /// Product UPN for the credit type
  final String? productCode,

  /// Provisioning state
  final String? provisioningState,

  /// The reason for the credit. Not required if not applicable.
  final CreditReasonResponse? reason,

  /// Fully-qualified resource identifier of the resource. Format: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.BillingBenefits/{benefitType}/{benefitName}.
  final String? resourceId,

  /// The resource model definition representing SKU
  final SkuResponse? sku,

  /// Start DateTime.
  final String? startAt,

  /// Status of the credit
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// System identifier
  final String? systemId,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'billingAccountResourceId': ?billingAccountResourceId,
      'billingProfileResourceId': ?billingProfileResourceId,
      'breakdown': ?switch (breakdown) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CreditBreakdownItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'credit': ?credit?.toMap(),
      'customerId': ?customerId,
      'endAt': ?endAt,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'policies': ?policies?.toMap(),
      'productCode': ?productCode,
      'provisioningState': ?provisioningState,
      'reason': ?reason?.toMap(),
      'resourceId': ?resourceId,
      'sku': ?sku?.toMap(),
      'startAt': ?startAt,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'systemId': ?systemId,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingAccountResourceId: pulumi.decodeOptional(
        map['billingAccountResourceId'],
        pulumi.decodeString,
      ),
      billingProfileResourceId: pulumi.decodeOptional(
        map['billingProfileResourceId'],
        pulumi.decodeString,
      ),
      breakdown: pulumi.decodeOptional(
        map['breakdown'],
        (value) =>
            pulumi.decodeObjectList(value, CreditBreakdownItemResponse.fromMap),
      ),
      credit: pulumi.decodeNullableObject(
        map['credit'],
        CommitmentResponse.fromMap,
      ),
      customerId: pulumi.decodeOptional(map['customerId'], pulumi.decodeString),
      endAt: pulumi.decodeOptional(map['endAt'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      policies: pulumi.decodeNullableObject(
        map['policies'],
        CreditPoliciesResponse.fromMap,
      ),
      productCode: pulumi.decodeOptional(
        map['productCode'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeNullableObject(
        map['reason'],
        CreditReasonResponse.fromMap,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      startAt: pulumi.decodeOptional(map['startAt'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      systemId: pulumi.decodeOptional(map['systemId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
