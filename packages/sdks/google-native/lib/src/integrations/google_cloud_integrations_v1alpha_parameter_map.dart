// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_parameter_map_entry.dart';
import 'google_cloud_integrations_v1alpha_parameter_map_key_type.dart';
import 'google_cloud_integrations_v1alpha_parameter_map_value_type.dart';

/// A generic multi-map that holds key value pairs. They keys and values can be of any type, unless specified.
class const GoogleCloudIntegrationsV1alphaParameterMap({
  /// A list of parameter map entries.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaParameterMapEntry>?>?
  entries,

  /// Option to specify key type for all entries of the map. If provided then field types for all entries must conform to this.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMapKeyType?>?
  keyType,

  /// Option to specify value type for all entries of the map. If provided then field types for all entries must conform to this.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaParameterMapValueType?>?
  valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaParameterMapEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaParameterMapEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapKeyType,
            String
          >(keyType, (value) => value.wireValue),
      'valueType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaParameterMapValueType,
            String
          >(valueType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaParameterMapEntry.fromMap,
        ),
      ),
      keyType: pulumi.decodeEnumOptionalInput(
        map['keyType'],
        GoogleCloudIntegrationsV1alphaParameterMapKeyType.fromValue,
      ),
      valueType: pulumi.decodeEnumOptionalInput(
        map['valueType'],
        GoogleCloudIntegrationsV1alphaParameterMapValueType.fromValue,
      ),
    );
  }
}
