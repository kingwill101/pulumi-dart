// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_workbook_managed_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMyWorkbook.
class const GetMyWorkbookResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Workbook category, as defined by the user at creation time.
  final String? category,

  /// The user-defined name of the private workbook.
  final String? displayName,

  /// Resource etag
  final Map<String, String>? etag,

  /// Azure resource Id
  final String? id,

  /// Identity used for BYOS
  final MyWorkbookManagedIdentityResponse? identity,

  /// The kind of workbook. Choices are user and shared.
  final String? kind,

  /// Resource location
  final String? location,

  /// Azure resource name
  final String? name,

  /// Configuration of this particular private workbook. Configuration data is a string containing valid JSON
  final String? serializedData,

  /// Optional resourceId for a source resource.
  final String? sourceId,

  /// BYOS Storage Account URI
  final String? storageUri,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Date and time in UTC of the last modification that was made to this private workbook definition.
  final String? timeModified,

  /// Azure resource type
  final String? type,

  /// Unique user id of the specific user that owns this private workbook.
  final String? userId,

  /// This instance's version of the data model. This can change as new features are added that can be marked private workbook.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'category': ?category,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(
        map['etag'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        MyWorkbookManagedIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
