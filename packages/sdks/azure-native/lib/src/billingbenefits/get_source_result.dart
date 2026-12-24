// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_response.dart';
import 'managed_service_identity_response.dart';
import 'plan_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSource.
class const GetSourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Commitment towards the benefit.
  final CommitmentResponse? credit,

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed service identity (system assigned and/or user assigned identities)
  final ManagedServiceIdentityResponse? identity,

  /// The billing period of the impact for the resource. Format YYYYMM
  final String? impactedBillingPeriod,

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

  /// The resource model definition representing SKU
  final SkuResponse? sku,

  /// The uri of the resource impacted which lead to the grant of the credit.
  final String? sourceResourceId,

  /// Status of the credit
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'credit': ?credit?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'impactedBillingPeriod': ?impactedBillingPeriod,
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'sku': ?sku?.toMap(),
      'sourceResourceId': ?sourceResourceId,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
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
      credit: pulumi.decodeNullableObject(
        map['credit'],
        CommitmentResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      impactedBillingPeriod: pulumi.decodeOptional(
        map['impactedBillingPeriod'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
