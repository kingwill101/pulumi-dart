// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_parameter_map_entry_response.dart';

/// A generic multi-map that holds key value pairs. They keys and values can be of any type, unless specified.
class const GoogleCloudIntegrationsV1alphaParameterMapResponse({
  /// A list of parameter map entries.
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaParameterMapEntryResponse>
  >
  entries,

  /// Option to specify key type for all entries of the map. If provided then field types for all entries must conform to this.
  required final pulumi.Input<String> keyType,

  /// Option to specify value type for all entries of the map. If provided then field types for all entries must conform to this.
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaParameterMapEntryResponse>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaParameterMapEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyType': keyType,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaParameterMapEntryResponse.fromMap,
        ),
      ),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
