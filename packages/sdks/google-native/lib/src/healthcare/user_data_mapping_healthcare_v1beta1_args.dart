// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_healthcare_v1beta1.dart';

/// {@template pulumi_healthcare_v1beta1_user_data_mapping_healthcare_v1beta1_args_doc}
/// The set of arguments for UserDataMapping.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_user_data_mapping_healthcare_v1beta1_args_doc}
class const UserDataMappingHealthcareV1beta1Args({
  required final pulumi.Input<String> consentStoreId,

  /// A unique identifier for the mapped resource.
  required final pulumi.Input<String> dataId,
  required final pulumi.Input<String> datasetId,
  final pulumi.Input<String?>? location,

  /// Resource name of the User data mapping, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/userDataMappings/{user_data_mapping_id}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Attributes of the resource. Only explicitly set attributes are displayed here. Attribute definitions with defaults set implicitly apply to these User data mappings. Attributes listed here must be single valued, that is, exactly one value is specified for the field "values" in each Attribute.
  final pulumi.Input<List<AttributeHealthcareV1beta1>?>? resourceAttributes,

  /// User's UUID provided by the client.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentStoreId': consentStoreId,
      'dataId': dataId,
      'datasetId': datasetId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttributeHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  AttributeHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentStoreId: pulumi.decodeInput(
        map['consentStoreId'],
        pulumi.decodeString,
      ),
      dataId: pulumi.decodeInput(map['dataId'], pulumi.decodeString),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceAttributes: pulumi.decodeOptionalInput(
        map['resourceAttributes'],
        (value) =>
            pulumi.decodeObjectList(value, AttributeHealthcareV1beta1.fromMap),
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
