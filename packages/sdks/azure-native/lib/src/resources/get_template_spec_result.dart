// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'template_spec_version_info_response.dart';

/// Result data returned by getTemplateSpec.
class const GetTemplateSpecResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Template Spec description.
  final String? description,

  /// Template Spec display name.
  final String? displayName,

  /// String Id used to locate any resource on Azure.
  final String? id,

  /// The location of the Template Spec. It cannot be changed after Template Spec creation. It must be one of the supported Azure locations.
  final String? location,

  /// The Template Spec metadata. Metadata is an open-ended object and is typically a collection of key-value pairs.
  final dynamic metadata,

  /// Name of this resource.
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Type of this resource.
  final String? type,

  /// High-level information about the versions within this Template Spec. The keys are the version names. Only populated if the $expand query parameter is set to 'versions'.
  final Map<String, TemplateSpecVersionInfoResponse>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            TemplateSpecVersionInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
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
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectMap(
          value,
          TemplateSpecVersionInfoResponse.fromMap,
        ),
      ),
    );
  }
}
