// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_parameters_date_time_parameter.dart';
import 'analysis_parameters_decimal_parameter.dart';
import 'analysis_parameters_integer_parameter.dart';
import 'analysis_parameters_string_parameter.dart';

class const AnalysisParameters({
  /// List of parameters that have a data type of date-time. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DateTimeParameter.html).
  final pulumi.Input<List<AnalysisParametersDateTimeParameter>?>?
  dateTimeParameters,

  /// List of parameters that have a data type of decimal. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DecimalParameter.html).
  final pulumi.Input<List<AnalysisParametersDecimalParameter>?>?
  decimalParameters,

  /// List of parameters that have a data type of integer. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_IntegerParameter.html).
  final pulumi.Input<List<AnalysisParametersIntegerParameter>?>?
  integerParameters,

  /// List of parameters that have a data type of string. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_StringParameter.html).
  final pulumi.Input<List<AnalysisParametersStringParameter>?>?
  stringParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalysisParametersDateTimeParameter>,
            List<Map<String, dynamic>>
          >(
            dateTimeParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisParametersDateTimeParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'decimalParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalysisParametersDecimalParameter>,
            List<Map<String, dynamic>>
          >(
            decimalParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisParametersDecimalParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integerParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalysisParametersIntegerParameter>,
            List<Map<String, dynamic>>
          >(
            integerParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisParametersIntegerParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalysisParametersStringParameter>,
            List<Map<String, dynamic>>
          >(
            stringParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisParametersStringParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateTimeParameters: pulumi.decodeOptionalInput(
        map['dateTimeParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalysisParametersDateTimeParameter.fromMap,
        ),
      ),
      decimalParameters: pulumi.decodeOptionalInput(
        map['decimalParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalysisParametersDecimalParameter.fromMap,
        ),
      ),
      integerParameters: pulumi.decodeOptionalInput(
        map['integerParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalysisParametersIntegerParameter.fromMap,
        ),
      ),
      stringParameters: pulumi.decodeOptionalInput(
        map['stringParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalysisParametersStringParameter.fromMap,
        ),
      ),
    );
  }
}
