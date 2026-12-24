// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_template_artifact_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTemplateSpecVersion.
class const GetTemplateSpecVersionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Template Spec version description.
  final String? description,

  /// String Id used to locate any resource on Azure.
  final String? id,

  /// An array of linked template artifacts.
  final List<LinkedTemplateArtifactResponse>? linkedTemplates,

  /// The location of the Template Spec Version. It must match the location of the parent Template Spec.
  final String? location,

  /// The main Azure Resource Manager template content.
  final dynamic mainTemplate,

  /// The version metadata. Metadata is an open-ended object and is typically a collection of key-value pairs.
  final dynamic metadata,

  /// Name of this resource.
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Type of this resource.
  final String? type,

  /// The Azure Resource Manager template UI definition content.
  final dynamic uiFormDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'linkedTemplates': ?switch (linkedTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LinkedTemplateArtifactResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'mainTemplate': ?mainTemplate,
      'metadata': ?metadata,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uiFormDefinition': ?uiFormDefinition,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkedTemplates: pulumi.decodeOptional(
        map['linkedTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedTemplateArtifactResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mainTemplate: pulumi.decodeOptional(
        map['mainTemplate'],
        (value) => value,
      ),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uiFormDefinition: pulumi.decodeOptional(
        map['uiFormDefinition'],
        (value) => value,
      ),
    );
  }
}
