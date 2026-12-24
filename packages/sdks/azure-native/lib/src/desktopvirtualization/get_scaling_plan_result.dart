// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_model_with_allowed_property_set_response_identity.dart';
import 'resource_model_with_allowed_property_set_response_plan.dart';
import 'resource_model_with_allowed_property_set_response_sku.dart';
import 'scaling_host_pool_reference_response.dart';
import 'scaling_schedule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScalingPlan.
class GetScalingPlanResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Description of scaling plan.
  final String? description;

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag;

  /// Exclusion tag for scaling plan.
  final String? exclusionTag;

  /// User friendly name of scaling plan.
  final String? friendlyName;

  /// List of ScalingHostPoolReference definitions.
  final List<ScalingHostPoolReferenceResponse>? hostPoolReferences;

  /// HostPool type for desktop.
  final String? hostPoolType;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;
  final ResourceModelWithAllowedPropertySetResponseIdentity? identity;

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind;

  /// The geo-location where the resource lives
  final String? location;

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final String? managedBy;

  /// The name of the resource
  final String? name;

  /// ObjectId of scaling plan. (internal use)
  final String? objectId;
  final ResourceModelWithAllowedPropertySetResponsePlan? plan;

  /// List of ScalingPlanPooledSchedule definitions.
  final List<ScalingScheduleResponse>? schedules;
  final ResourceModelWithAllowedPropertySetResponseSku? sku;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Timezone of the scaling plan.
  final String? timeZone;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetScalingPlanResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] Description of scaling plan.
  /// [etag] The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  /// [exclusionTag] Exclusion tag for scaling plan.
  /// [friendlyName] User friendly name of scaling plan.
  /// [hostPoolReferences] List of ScalingHostPoolReference definitions.
  /// [hostPoolType] HostPool type for desktop.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] Optional.
  /// [kind] Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  /// [location] The geo-location where the resource lives
  /// [managedBy] The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  /// [name] The name of the resource
  /// [objectId] ObjectId of scaling plan. (internal use)
  /// [plan] Optional.
  /// [schedules] List of ScalingPlanPooledSchedule definitions.
  /// [sku] Optional.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [timeZone] Timezone of the scaling plan.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.description,
    this.etag,
    this.exclusionTag,
    this.friendlyName,
    this.hostPoolReferences,
    String? hostPoolType,
    this.id,
    this.identity,
    this.kind,
    this.location,
    this.managedBy,
    this.name,
    this.objectId,
    this.plan,
    this.schedules,
    this.sku,
    this.systemData,
    this.tags,
    this.timeZone,
    this.type,
  }) : hostPoolType = hostPoolType ?? 'Pooled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'exclusionTag': ?exclusionTag,
      'friendlyName': ?friendlyName,
      'hostPoolReferences': ?switch (hostPoolReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ScalingHostPoolReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hostPoolType': ?hostPoolType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'objectId': ?objectId,
      'plan': ?plan?.toMap(),
      'schedules': ?switch (schedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ScalingScheduleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeZone': ?timeZone,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      exclusionTag: pulumi.decodeOptional(
        map['exclusionTag'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolReferences: pulumi.decodeOptional(
        map['hostPoolReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ScalingHostPoolReferenceResponse.fromMap,
        ),
      ),
      hostPoolType: pulumi.decodeOptional(
        map['hostPoolType'],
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
      schedules: pulumi.decodeOptional(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, ScalingScheduleResponse.fromMap),
      ),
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
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
