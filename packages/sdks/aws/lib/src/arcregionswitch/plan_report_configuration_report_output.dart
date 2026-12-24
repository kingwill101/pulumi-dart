// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_report_configuration_report_output_s3_configuration.dart';

class const PlanReportConfigurationReportOutput({
  /// S3 output configuration. See `s3Configuration` Block for details.
  final pulumi.Input<List<PlanReportConfigurationReportOutputS3Configuration>?>?
  s3Configurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanReportConfigurationReportOutputS3Configuration>,
            List<Map<String, dynamic>>
          >(
            s3Configurations,
            (value) =>
                pulumi.Input.encodeList<
                  PlanReportConfigurationReportOutputS3Configuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configurations: pulumi.decodeOptionalInput(
        map['s3Configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanReportConfigurationReportOutputS3Configuration.fromMap,
        ),
      ),
    );
  }
}
