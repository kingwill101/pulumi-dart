// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_parameters_date_time_parameter.dart';
import 'dashboard_parameters_decimal_parameter.dart';
import 'dashboard_parameters_integer_parameter.dart';
import 'dashboard_parameters_string_parameter.dart';

class const DashboardParameters({
  /// List of parameters that have a data type of date-time. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DateTimeParameter.html).
  final pulumi.Input<List<DashboardParametersDateTimeParameter>?>?
  dateTimeParameters,

  /// List of parameters that have a data type of decimal. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DecimalParameter.html).
  final pulumi.Input<List<DashboardParametersDecimalParameter>?>?
  decimalParameters,

  /// List of parameters that have a data type of integer. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_IntegerParameter.html).
  final pulumi.Input<List<DashboardParametersIntegerParameter>?>?
  integerParameters,

  /// List of parameters that have a data type of string. See [AWS API Documentation for complete description](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_StringParameter.html).
  final pulumi.Input<List<DashboardParametersStringParameter>?>?
  stringParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardParametersDateTimeParameter>,
            List<Map<String, dynamic>>
          >(
            dateTimeParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardParametersDateTimeParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'decimalParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardParametersDecimalParameter>,
            List<Map<String, dynamic>>
          >(
            decimalParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardParametersDecimalParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integerParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardParametersIntegerParameter>,
            List<Map<String, dynamic>>
          >(
            integerParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardParametersIntegerParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardParametersStringParameter>,
            List<Map<String, dynamic>>
          >(
            stringParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardParametersStringParameter,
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
          DashboardParametersDateTimeParameter.fromMap,
        ),
      ),
      decimalParameters: pulumi.decodeOptionalInput(
        map['decimalParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardParametersDecimalParameter.fromMap,
        ),
      ),
      integerParameters: pulumi.decodeOptionalInput(
        map['integerParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardParametersIntegerParameter.fromMap,
        ),
      ),
      stringParameters: pulumi.decodeOptionalInput(
        map['stringParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardParametersStringParameter.fromMap,
        ),
      ),
    );
  }
}
