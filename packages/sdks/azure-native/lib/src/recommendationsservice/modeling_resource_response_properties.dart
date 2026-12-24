// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'modeling_input_data_response.dart';

/// Modeling resource properties.
class const ModelingResourceResponseProperties({
  /// Modeling features controls the set of supported scenarios\models being computed. This can only be set at Modeling creation.
  final pulumi.Input<String?>? features,

  /// Modeling frequency controls the modeling compute frequency.
  final pulumi.Input<String?>? frequency,

  /// The configuration to raw CDM data to be used as Modeling resource input.
  final pulumi.Input<ModelingInputDataResponse?>? inputData,

  /// The resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Modeling size controls the maximum supported input data size.
  final pulumi.Input<String?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'features': ?features,
      'frequency': ?frequency,
      'inputData':
          ?pulumi.Input.mapOptionalInputValue<
            ModelingInputDataResponse,
            Map<String, dynamic>
          >(inputData, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalInput(
        map['features'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      inputData: pulumi.decodeOptionalObjectInput(
        map['inputData'],
        ModelingInputDataResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
    );
  }
}
