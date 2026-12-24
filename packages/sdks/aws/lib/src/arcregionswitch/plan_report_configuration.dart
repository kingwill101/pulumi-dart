// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_report_configuration_report_output.dart';

class const PlanReportConfiguration({
  /// Output destination for the report. See `reportOutput` Block for details.
  final pulumi.Input<List<PlanReportConfigurationReportOutput>?>? reportOutputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reportOutputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanReportConfigurationReportOutput>,
            List<Map<String, dynamic>>
          >(
            reportOutputs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanReportConfigurationReportOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportOutputs: pulumi.decodeOptionalInput(
        map['reportOutputs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanReportConfigurationReportOutput.fromMap,
        ),
      ),
    );
  }
}
