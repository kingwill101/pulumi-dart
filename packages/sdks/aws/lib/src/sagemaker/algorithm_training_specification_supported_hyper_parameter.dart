// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_training_specification_supported_hyper_parameter_range.dart';

class const AlgorithmTrainingSpecificationSupportedHyperParameter({
  /// Default value for the hyperparameter.
  final pulumi.Input<String?>? defaultValue,

  /// Description of the hyperparameter.
  final pulumi.Input<String?>? description,

  /// Whether the hyperparameter is required.
  final pulumi.Input<bool?>? isRequired,

  /// Whether the hyperparameter can be tuned.
  final pulumi.Input<bool?>? isTunable,

  /// Hyperparameter name.
  required final pulumi.Input<String> name,

  /// Allowed value range for the hyperparameter. See Parameter Range.
  final pulumi.Input<
    AlgorithmTrainingSpecificationSupportedHyperParameterRange?
  >?
  range,

  /// Hyperparameter type. Allowed values are: `Integer`, `Continuous`, `Categorical`, and `FreeText`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'isRequired': ?isRequired,
      'isTunable': ?isTunable,
      'name': name,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTrainingSpecificationSupportedHyperParameterRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      isTunable: pulumi.decodeOptionalInput(
        map['isTunable'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      range: pulumi.decodeOptionalObjectInput(
        map['range'],
        AlgorithmTrainingSpecificationSupportedHyperParameterRange.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
