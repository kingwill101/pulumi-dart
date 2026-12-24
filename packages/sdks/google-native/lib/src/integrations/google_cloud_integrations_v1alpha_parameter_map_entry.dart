// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_parameter_map_field.dart';

/// Entry is a pair of key and value.
class const GoogleCloudIntegrationsV1alphaParameterMapEntry({
  /// Key of the map entry.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMapField?>? key,

  /// Value of the map entry.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMapField?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapField,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapField,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        GoogleCloudIntegrationsV1alphaParameterMapField.fromMap,
      ),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        GoogleCloudIntegrationsV1alphaParameterMapField.fromMap,
      ),
    );
  }
}
