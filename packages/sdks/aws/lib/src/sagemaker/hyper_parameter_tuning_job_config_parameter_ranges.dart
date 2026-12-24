// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_config_parameter_ranges_auto_parameter.dart';
import 'hyper_parameter_tuning_job_config_parameter_ranges_categorical_parameter_range.dart';
import 'hyper_parameter_tuning_job_config_parameter_ranges_continuous_parameter_range.dart';
import 'hyper_parameter_tuning_job_config_parameter_ranges_integer_parameter_range.dart';

class const HyperParameterTuningJobConfigParameterRanges({
  /// Parameter list for automatic range selection.
  final pulumi.Input<
    List<HyperParameterTuningJobConfigParameterRangesAutoParameter>?
  >?
  autoParameters,

  /// Categorical parameter ranges.
  final pulumi.Input<
    List<HyperParameterTuningJobConfigParameterRangesCategoricalParameterRange>?
  >?
  categoricalParameterRanges,

  /// Continuous parameter ranges.
  final pulumi.Input<
    List<HyperParameterTuningJobConfigParameterRangesContinuousParameterRange>?
  >?
  continuousParameterRanges,

  /// Integer parameter ranges.
  final pulumi.Input<
    List<HyperParameterTuningJobConfigParameterRangesIntegerParameterRange>?
  >?
  integerParameterRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperParameterTuningJobConfigParameterRangesAutoParameter>,
            List<Map<String, dynamic>>
          >(
            autoParameters,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobConfigParameterRangesAutoParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'categoricalParameterRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobConfigParameterRangesCategoricalParameterRange
            >,
            List<Map<String, dynamic>>
          >(
            categoricalParameterRanges,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobConfigParameterRangesCategoricalParameterRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'continuousParameterRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobConfigParameterRangesContinuousParameterRange
            >,
            List<Map<String, dynamic>>
          >(
            continuousParameterRanges,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobConfigParameterRangesContinuousParameterRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integerParameterRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobConfigParameterRangesIntegerParameterRange
            >,
            List<Map<String, dynamic>>
          >(
            integerParameterRanges,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobConfigParameterRangesIntegerParameterRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoParameters: pulumi.decodeOptionalInput(
        map['autoParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobConfigParameterRangesAutoParameter.fromMap,
        ),
      ),
      categoricalParameterRanges: pulumi.decodeOptionalInput(
        map['categoricalParameterRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobConfigParameterRangesCategoricalParameterRange
              .fromMap,
        ),
      ),
      continuousParameterRanges: pulumi.decodeOptionalInput(
        map['continuousParameterRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobConfigParameterRangesContinuousParameterRange
              .fromMap,
        ),
      ),
      integerParameterRanges: pulumi.decodeOptionalInput(
        map['integerParameterRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobConfigParameterRangesIntegerParameterRange
              .fromMap,
        ),
      ),
    );
  }
}
