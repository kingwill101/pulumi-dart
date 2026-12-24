// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_environment_configuration.dart';
import 'group_model_configuration.dart';
import 'string_string_key_value_pair.dart';

/// Inference group configuration
class const InferenceGroup({
  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// Gets or sets environment configuration for the inference group. Used if PoolType=ScaleUnit.
  final pulumi.Input<GroupEnvironmentConfiguration?>? environmentConfiguration,

  /// Gets or sets model configuration for the inference group. Used if PoolType=ScaleUnit.
  final pulumi.Input<GroupModelConfiguration?>? modelConfiguration,

  /// Gets or sets compute instance type.
  final pulumi.Input<String?>? nodeSkuType,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePair>?>? properties,

  /// Gets or sets Scale Unit size.
  final pulumi.Input<int?>? scaleUnitSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupEnvironmentConfiguration,
            Map<String, dynamic>
          >(environmentConfiguration, (value) => value.toMap()),
      'modelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupModelConfiguration,
            Map<String, dynamic>
          >(modelConfiguration, (value) => value.toMap()),
      'nodeSkuType': ?nodeSkuType,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringStringKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  StringStringKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        GroupEnvironmentConfiguration.fromMap,
      ),
      modelConfiguration: pulumi.decodeOptionalObjectInput(
        map['modelConfiguration'],
        GroupModelConfiguration.fromMap,
      ),
      nodeSkuType: pulumi.decodeOptionalInput(
        map['nodeSkuType'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectList(value, StringStringKeyValuePair.fromMap),
      ),
      scaleUnitSize: pulumi.decodeOptionalInput(
        map['scaleUnitSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
