// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_unit_configuration.dart';
import 'string_string_key_value_pair.dart';

/// Inference pool configuration
class const InferencePool({
  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePair>?>? properties,

  /// Gets or sets ScaleUnitConfiguration for the inference pool. Used if PoolType=ScaleUnit.
  final pulumi.Input<ScaleUnitConfiguration?>? scaleUnitConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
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
      'scaleUnitConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleUnitConfiguration,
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
        (value) =>
            pulumi.decodeObjectList(value, StringStringKeyValuePair.fromMap),
      ),
      scaleUnitConfiguration: pulumi.decodeOptionalObjectInput(
        map['scaleUnitConfiguration'],
        ScaleUnitConfiguration.fromMap,
      ),
    );
  }
}
