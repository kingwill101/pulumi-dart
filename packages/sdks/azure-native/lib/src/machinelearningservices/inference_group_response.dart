// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_environment_configuration_response.dart';
import 'group_model_configuration_response.dart';
import 'string_string_key_value_pair_response.dart';

/// Inference group configuration
class const InferenceGroupResponse({
  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// Gets or sets environment configuration for the inference group. Used if PoolType=ScaleUnit.
  final pulumi.Input<GroupEnvironmentConfigurationResponse?>?
  environmentConfiguration,

  /// Gets or sets model configuration for the inference group. Used if PoolType=ScaleUnit.
  final pulumi.Input<GroupModelConfigurationResponse?>? modelConfiguration,

  /// Gets or sets compute instance type.
  final pulumi.Input<String?>? nodeSkuType,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePairResponse>?>? properties,

  /// Provisioning state for the inference group.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets Scale Unit size.
  final pulumi.Input<int?>? scaleUnitSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupEnvironmentConfigurationResponse,
            Map<String, dynamic>
          >(environmentConfiguration, (value) => value.toMap()),
      'modelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupModelConfigurationResponse,
            Map<String, dynamic>
          >(modelConfiguration, (value) => value.toMap()),
      'nodeSkuType': ?nodeSkuType,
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
      'scaleUnitSize': ?scaleUnitSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentConfiguration: pulumi.decodeOptionalObjectInput(
        map['environmentConfiguration'],
        GroupEnvironmentConfigurationResponse.fromMap,
      ),
      modelConfiguration: pulumi.decodeOptionalObjectInput(
        map['modelConfiguration'],
        GroupModelConfigurationResponse.fromMap,
      ),
      nodeSkuType: pulumi.decodeOptionalInput(
        map['nodeSkuType'],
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
      scaleUnitSize: pulumi.decodeOptionalInput(
        map['scaleUnitSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
