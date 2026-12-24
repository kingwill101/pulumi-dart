// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_response_healthcare_v1beta1.dart';

/// Result data returned by getUserDataMapping.
class const GetUserDataMappingHealthcareV1beta1Result({
  /// Indicates the time when this mapping was archived.
  final String? archiveTime,

  /// Indicates whether this mapping is archived.
  final bool? archived,

  /// A unique identifier for the mapped resource.
  final String? dataId,

  /// Resource name of the User data mapping, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/userDataMappings/{user_data_mapping_id}`.
  final String? name,

  /// Attributes of the resource. Only explicitly set attributes are displayed here. Attribute definitions with defaults set implicitly apply to these User data mappings. Attributes listed here must be single valued, that is, exactly one value is specified for the field "values" in each Attribute.
  final List<AttributeResponseHealthcareV1beta1>? resourceAttributes,

  /// User's UUID provided by the client.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveTime': ?archiveTime,
      'archived': ?archived,
      'dataId': ?dataId,
      'name': ?name,
      'resourceAttributes': ?switch (resourceAttributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AttributeResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveTime: pulumi.decodeOptional(
        map['archiveTime'],
        pulumi.decodeString,
      ),
      archived: pulumi.decodeOptional(map['archived'], pulumi.decodeBool),
      dataId: pulumi.decodeOptional(map['dataId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceAttributes: pulumi.decodeOptional(
        map['resourceAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          AttributeResponseHealthcareV1beta1.fromMap,
        ),
      ),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
