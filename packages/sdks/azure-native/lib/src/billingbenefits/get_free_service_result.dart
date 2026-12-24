// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'plan_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFreeService.
class const GetFreeServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Billing account resource id where the free services metadata is present.
  final String? billingAccountResourceId,

  /// Billing profile resource id where the free services are scoped to.
  final String? billingProfileResourceId,

  /// Customer resource id where the free services are scoped to.
  final String? customerResourceId,

  /// Expiration date and time of the free services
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

  /// This is the catalog UPN for the product.
  final String? productCode,

  /// Provisioning state of Free Services as assigned by RPaaS. This indicates the last operation's status. For all practical purposes, this can be ignored. For current status of Free Services resource, refer to FreeServicesStatus.
  final String? provisioningState,

  /// The resource model definition representing SKU
  final SkuResponse? sku,

  /// Date and time when the free services become active
  final String? startAt,

  /// Current status of the free services
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// This is the globally unique identifier of the free services which will not change for its lifetime.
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
      'customerResourceId': ?customerResourceId,
      'endAt': ?endAt,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'productCode': ?productCode,
      'provisioningState': ?provisioningState,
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
      customerResourceId: pulumi.decodeOptional(
        map['customerResourceId'],
        pulumi.decodeString,
      ),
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
      productCode: pulumi.decodeOptional(
        map['productCode'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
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
