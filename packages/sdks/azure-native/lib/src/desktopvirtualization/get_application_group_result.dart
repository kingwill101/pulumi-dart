// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_model_with_allowed_property_set_response_identity.dart';
import 'resource_model_with_allowed_property_set_response_plan.dart';
import 'resource_model_with_allowed_property_set_response_sku.dart';
import 'system_data_response.dart';

/// Result data returned by getApplicationGroup.
class const GetApplicationGroupResult({
  /// Resource Type of ApplicationGroup.
  final String? applicationGroupType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Is cloud pc resource.
  final bool? cloudPcResource,

  /// Description of ApplicationGroup.
  final String? description,

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag,

  /// Friendly name of ApplicationGroup.
  final String? friendlyName,

  /// HostPool arm path of ApplicationGroup.
  final String? hostPoolArmPath,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,
  final ResourceModelWithAllowedPropertySetResponseIdentity? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final String? managedBy,

  /// The name of the resource
  final String? name,

  /// ObjectId of ApplicationGroup. (internal use)
  final String? objectId,
  final ResourceModelWithAllowedPropertySetResponsePlan? plan,

  /// Boolean representing whether the applicationGroup is show in the feed.
  final bool? showInFeed,
  final ResourceModelWithAllowedPropertySetResponseSku? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Workspace arm path of ApplicationGroup.
  final String? workspaceArmPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupType': ?applicationGroupType,
      'azureApiVersion': ?azureApiVersion,
      'cloudPcResource': ?cloudPcResource,
      'description': ?description,
      'etag': ?etag,
      'friendlyName': ?friendlyName,
      'hostPoolArmPath': ?hostPoolArmPath,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'objectId': ?objectId,
      'plan': ?plan?.toMap(),
      'showInFeed': ?showInFeed,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'workspaceArmPath': ?workspaceArmPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupType: pulumi.decodeOptional(
        map['applicationGroupType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudPcResource: pulumi.decodeOptional(
        map['cloudPcResource'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolArmPath: pulumi.decodeOptional(
        map['hostPoolArmPath'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceModelWithAllowedPropertySetResponseIdentity.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(
        map['plan'],
        ResourceModelWithAllowedPropertySetResponsePlan.fromMap,
      ),
      showInFeed: pulumi.decodeOptional(map['showInFeed'], pulumi.decodeBool),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ResourceModelWithAllowedPropertySetResponseSku.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workspaceArmPath: pulumi.decodeOptional(
        map['workspaceArmPath'],
        pulumi.decodeString,
      ),
    );
  }
}
