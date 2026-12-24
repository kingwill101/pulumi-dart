// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_field_config_response.dart';

/// Result data returned by getSchema.
class const GetSchemaResult({
  /// Configurations for fields of the schema.
  final List<GoogleCloudDiscoveryengineV1alphaFieldConfigResponse>?
  fieldConfigs,

  /// The JSON representation of the schema.
  final String? jsonSchema,

  /// Immutable. The full resource name of the schema, in the format of `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/schemas/{schema}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final String? name,

  /// The structured representation of the schema.
  final Map<String, String>? structSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldConfigs': ?switch (fieldConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDiscoveryengineV1alphaFieldConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'jsonSchema': ?jsonSchema,
      'name': ?name,
      'structSchema': ?structSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldConfigs: pulumi.decodeOptional(
        map['fieldConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDiscoveryengineV1alphaFieldConfigResponse.fromMap,
        ),
      ),
      jsonSchema: pulumi.decodeOptional(map['jsonSchema'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      structSchema: pulumi.decodeOptional(
        map['structSchema'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
