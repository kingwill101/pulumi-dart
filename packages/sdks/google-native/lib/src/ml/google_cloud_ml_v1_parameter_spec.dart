// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_parameter_spec_scale_type.dart';
import 'google_cloud_ml_v1_parameter_spec_type.dart';

/// Represents a single hyperparameter to optimize.
class const GoogleCloudMlV1ParameterSpec({
  /// Required if type is `CATEGORICAL`. The list of possible categories.
  final pulumi.Input<List<String>?>? categoricalValues,

  /// Required if type is `DISCRETE`. A list of feasible points. The list should be in strictly increasing order. For instance, this parameter might have possible settings of 1.5, 2.5, and 4.0. This list should not contain more than 1,000 values.
  final pulumi.Input<List<double>?>? discreteValues,

  /// Required if type is `DOUBLE` or `INTEGER`. This field should be unset if type is `CATEGORICAL`. This value should be integers if type is `INTEGER`.
  final pulumi.Input<double?>? maxValue,

  /// Required if type is `DOUBLE` or `INTEGER`. This field should be unset if type is `CATEGORICAL`. This value should be integers if type is INTEGER.
  final pulumi.Input<double?>? minValue,

  /// The parameter name must be unique amongst all ParameterConfigs in a HyperparameterSpec message. E.g., "learning_rate".
  required final pulumi.Input<String> parameterName,

  /// Optional. How the parameter should be scaled to the hypercube. Leave unset for categorical parameters. Some kind of scaling is strongly recommended for real or integral parameters (e.g., `UNIT_LINEAR_SCALE`).
  final pulumi.Input<GoogleCloudMlV1ParameterSpecScaleType?>? scaleType,

  /// The type of the parameter.
  required final pulumi.Input<GoogleCloudMlV1ParameterSpecType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalValues': ?categoricalValues,
      'discreteValues': ?discreteValues,
      'maxValue': ?maxValue,
      'minValue': ?minValue,
      'parameterName': parameterName,
      'scaleType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1ParameterSpecScaleType,
            String
          >(scaleType, (value) => value.wireValue),
      'type':
          pulumi.Input.mapInputValue<GoogleCloudMlV1ParameterSpecType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalValues: pulumi.decodeOptionalInput(
        map['categoricalValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      discreteValues: pulumi.decodeOptionalInput(
        map['discreteValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeNumber,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeNumber,
      ),
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
      scaleType: pulumi.decodeEnumOptionalInput(
        map['scaleType'],
        GoogleCloudMlV1ParameterSpecScaleType.fromValue,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        GoogleCloudMlV1ParameterSpecType.fromValue,
      ),
    );
  }
}
