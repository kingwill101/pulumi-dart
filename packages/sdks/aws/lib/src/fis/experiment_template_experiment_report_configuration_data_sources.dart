// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_experiment_report_configuration_data_sources_cloudwatch_dashboard.dart';

class const ExperimentTemplateExperimentReportConfigurationDataSources({
  /// Data sources for the experiment report. See below.
  final pulumi.Input<
    List<
      ExperimentTemplateExperimentReportConfigurationDataSourcesCloudwatchDashboard
    >?
  >?
  cloudwatchDashboards,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchDashboards':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ExperimentTemplateExperimentReportConfigurationDataSourcesCloudwatchDashboard
            >,
            List<Map<String, dynamic>>
          >(
            cloudwatchDashboards,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateExperimentReportConfigurationDataSourcesCloudwatchDashboard,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchDashboards: pulumi.decodeOptionalInput(
        map['cloudwatchDashboards'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentTemplateExperimentReportConfigurationDataSourcesCloudwatchDashboard
              .fromMap,
        ),
      ),
    );
  }
}
