// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_training_specification_supported_hyper_parameter_range_categorical_parameter_range_specification.dart';
import 'algorithm_training_specification_supported_hyper_parameter_range_continuous_parameter_range_specification.dart';
import 'algorithm_training_specification_supported_hyper_parameter_range_integer_parameter_range_specification.dart';

class const AlgorithmTrainingSpecificationSupportedHyperParameterRange({
  /// Categorical range definition. See Categorical Parameter Range Specification.
  final pulumi.Input<
    AlgorithmTrainingSpecificationSupportedHyperParameterRangeCategoricalParameterRangeSpecification?
  >?
  categoricalParameterRangeSpecification,

  /// Continuous range definition. See Continuous Parameter Range Specification.
  final pulumi.Input<
    AlgorithmTrainingSpecificationSupportedHyperParameterRangeContinuousParameterRangeSpecification?
  >?
  continuousParameterRangeSpecification,

  /// Integer range definition. See Integer Parameter Range Specification.
  final pulumi.Input<
    AlgorithmTrainingSpecificationSupportedHyperParameterRangeIntegerParameterRangeSpecification?
  >?
  integerParameterRangeSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalParameterRangeSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTrainingSpecificationSupportedHyperParameterRangeCategoricalParameterRangeSpecification,
            Map<String, dynamic>
          >(categoricalParameterRangeSpecification, (value) => value.toMap()),
      'continuousParameterRangeSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTrainingSpecificationSupportedHyperParameterRangeContinuousParameterRangeSpecification,
            Map<String, dynamic>
          >(continuousParameterRangeSpecification, (value) => value.toMap()),
      'integerParameterRangeSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTrainingSpecificationSupportedHyperParameterRangeIntegerParameterRangeSpecification,
            Map<String, dynamic>
          >(integerParameterRangeSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalParameterRangeSpecification: pulumi.decodeOptionalObjectInput(
        map['categoricalParameterRangeSpecification'],
        AlgorithmTrainingSpecificationSupportedHyperParameterRangeCategoricalParameterRangeSpecification
            .fromMap,
      ),
      continuousParameterRangeSpecification: pulumi.decodeOptionalObjectInput(
        map['continuousParameterRangeSpecification'],
        AlgorithmTrainingSpecificationSupportedHyperParameterRangeContinuousParameterRangeSpecification
            .fromMap,
      ),
      integerParameterRangeSpecification: pulumi.decodeOptionalObjectInput(
        map['integerParameterRangeSpecification'],
        AlgorithmTrainingSpecificationSupportedHyperParameterRangeIntegerParameterRangeSpecification
            .fromMap,
      ),
    );
  }
}
