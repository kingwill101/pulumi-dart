// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_unit_configuration_response.dart';
import 'string_string_key_value_pair_response.dart';

/// Inference pool configuration
class const InferencePoolResponse({
  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePairResponse>?>? properties,

  /// Provisioning state for the pool.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets ScaleUnitConfiguration for the inference pool. Used if PoolType=ScaleUnit.
  final pulumi.Input<ScaleUnitConfigurationResponse?>? scaleUnitConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringStringKeyValuePairResponse>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  StringStringKeyValuePairResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'scaleUnitConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleUnitConfigurationResponse,
            Map<String, dynamic>
          >(scaleUnitConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          StringStringKeyValuePairResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scaleUnitConfiguration: pulumi.decodeOptionalObjectInput(
        map['scaleUnitConfiguration'],
        ScaleUnitConfigurationResponse.fromMap,
      ),
    );
  }
}
