// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_report_config_frequency_options_end_date.dart';
import 'insights_report_config_frequency_options_start_date.dart';

class const InsightsReportConfigFrequencyOptions({
  /// The date to stop generating inventory reports. For example, {"day": 15, "month": 9, "year": 2022}.
  /// Structure is documented below.
  required final pulumi.Input<InsightsReportConfigFrequencyOptionsEndDate>
  endDate,

  /// The frequency in which inventory reports are generated. Values are DAILY or WEEKLY.
  /// Possible values are: `DAILY`, `WEEKLY`.
  required final pulumi.Input<String> frequency,

  /// The date to start generating inventory reports. For example, {"day": 15, "month": 8, "year": 2022}.
  /// Structure is documented below.
  required final pulumi.Input<InsightsReportConfigFrequencyOptionsStartDate>
  startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate':
          pulumi.Input.mapInputValue<
            InsightsReportConfigFrequencyOptionsEndDate,
            Map<String, dynamic>
          >(endDate, (value) => value.toMap()),
      'frequency': frequency,
      'startDate':
          pulumi.Input.mapInputValue<
            InsightsReportConfigFrequencyOptionsStartDate,
            Map<String, dynamic>
          >(startDate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeObjectInput(
        map['endDate'],
        InsightsReportConfigFrequencyOptionsEndDate.fromMap,
      ),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      startDate: pulumi.decodeObjectInput(
        map['startDate'],
        InsightsReportConfigFrequencyOptionsStartDate.fromMap,
      ),
    );
  }
}
