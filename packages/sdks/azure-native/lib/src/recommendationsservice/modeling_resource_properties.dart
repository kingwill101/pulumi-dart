// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'modeling_input_data.dart';

/// Modeling resource properties.
class const ModelingResourceProperties({
  /// Modeling features controls the set of supported scenarios\models being computed. This can only be set at Modeling creation.
  final pulumi.Input<dynamic>? features,

  /// Modeling frequency controls the modeling compute frequency.
  final pulumi.Input<dynamic>? frequency,

  /// The configuration to raw CDM data to be used as Modeling resource input.
  final pulumi.Input<ModelingInputData?>? inputData,

  /// Modeling size controls the maximum supported input data size.
  final pulumi.Input<dynamic>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'features': ?features,
      'frequency': ?frequency,
      'inputData':
          ?pulumi.Input.mapOptionalInputValue<
            ModelingInputData,
            Map<String, dynamic>
          >(inputData, (value) => value.toMap()),
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalInput(map['features'], (value) => value),
      frequency: pulumi.decodeOptionalInput(map['frequency'], (value) => value),
      inputData: pulumi.decodeOptionalObjectInput(
        map['inputData'],
        ModelingInputData.fromMap,
      ),
      size: pulumi.decodeOptionalInput(map['size'], (value) => value),
    );
  }
}
