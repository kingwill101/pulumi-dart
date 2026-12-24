// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'workbook_resource_identity_response.dart';

/// Result data returned by getWorkbook.
class const GetWorkbookResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Workbook category, as defined by the user at creation time.
  final String? category,

  /// The description of the workbook.
  final String? description,

  /// The user-defined name (display name) of the workbook.
  final String? displayName,

  /// Resource etag
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Identity used for BYOS
  final WorkbookResourceIdentityResponse? identity,

  /// The kind of workbook. Only valid value is shared.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The unique revision id for this workbook definition
  final String? revision,

  /// Configuration of this particular workbook. Configuration data is a string containing valid JSON
  final String? serializedData,

  /// ResourceId for a source resource.
  final String? sourceId,

  /// The resourceId to the storage account when bring your own storage is used
  final String? storageUri,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Date and time in UTC of the last modification that was made to this workbook definition.
  final String? timeModified,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Unique user id of the specific user that owns this workbook.
  final String? userId,

  /// Workbook schema version format, like 'Notebook/1.0', which should match the workbook in serializedData
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'category': ?category,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'revision': ?revision,
      'serializedData': ?serializedData,
      'sourceId': ?sourceId,
      'storageUri': ?storageUri,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeModified': ?timeModified,
      'type': ?type,
      'userId': ?userId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        WorkbookResourceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeString),
      serializedData: pulumi.decodeOptional(
        map['serializedData'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptional(map['sourceId'], pulumi.decodeString),
      storageUri: pulumi.decodeOptional(map['storageUri'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeModified: pulumi.decodeOptional(
        map['timeModified'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
