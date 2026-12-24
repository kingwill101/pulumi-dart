// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_custom_action_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGalleryApplication.
class const GetGalleryApplicationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A list of custom actions that can be performed with all of the Gallery Application Versions within this Gallery Application.
  final List<GalleryApplicationCustomActionResponse>? customActions,

  /// The description of this gallery Application Definition resource. This property is updatable.
  final String? description,

  /// The end of life date of the gallery Application Definition. This property can be used for decommissioning purposes. This property is updatable.
  final String? endOfLifeDate,

  /// The Eula agreement for the gallery Application Definition.
  final String? eula,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The privacy statement uri.
  final String? privacyStatementUri,

  /// The release note uri.
  final String? releaseNoteUri,

  /// This property allows you to specify the supported type of the OS that application is built for. Possible values are: **Windows,** **Linux.**
  final String? supportedOSType,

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
      'customActions': ?switch (customActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GalleryApplicationCustomActionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privacyStatementUri': ?privacyStatementUri,
      'releaseNoteUri': ?releaseNoteUri,
      'supportedOSType': ?supportedOSType,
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
      customActions: pulumi.decodeOptional(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationCustomActionResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endOfLifeDate: pulumi.decodeOptional(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptional(map['eula'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptional(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      releaseNoteUri: pulumi.decodeOptional(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      supportedOSType: pulumi.decodeOptional(
        map['supportedOSType'],
        pulumi.decodeString,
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
    );
  }
}
