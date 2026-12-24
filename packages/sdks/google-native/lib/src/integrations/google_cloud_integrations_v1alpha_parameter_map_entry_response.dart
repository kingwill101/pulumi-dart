// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_parameter_map_field_response.dart';

/// Entry is a pair of key and value.
class const GoogleCloudIntegrationsV1alphaParameterMapEntryResponse({
  /// Key of the map entry.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaParameterMapFieldResponse
  >
  key,

  /// Value of the map entry.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaParameterMapFieldResponse
  >
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapFieldResponse,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'value':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapFieldResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeObjectInput(
        map['key'],
        GoogleCloudIntegrationsV1alphaParameterMapFieldResponse.fromMap,
      ),
      value: pulumi.decodeObjectInput(
        map['value'],
        GoogleCloudIntegrationsV1alphaParameterMapFieldResponse.fromMap,
      ),
    );
  }
}
