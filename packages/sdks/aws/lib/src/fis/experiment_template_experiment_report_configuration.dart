// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_experiment_report_configuration_data_sources.dart';
import 'experiment_template_experiment_report_configuration_outputs.dart';

class const ExperimentTemplateExperimentReportConfiguration({
  /// Data sources for the experiment report. See below.
  final pulumi.Input<
    ExperimentTemplateExperimentReportConfigurationDataSources?
  >?
  dataSources,

  /// Outputs for the experiment report. See below.
  final pulumi.Input<ExperimentTemplateExperimentReportConfigurationOutputs?>?
  outputs,

  /// Duration of the post-experiment period. Defaults to `PT20M`.
  final pulumi.Input<String?>? postExperimentDuration,

  /// Duration of the pre-experiment period. Defaults to `PT20M`.
  final pulumi.Input<String?>? preExperimentDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSources':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateExperimentReportConfigurationDataSources,
            Map<String, dynamic>
          >(dataSources, (value) => value.toMap()),
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateExperimentReportConfigurationOutputs,
            Map<String, dynamic>
          >(outputs, (value) => value.toMap()),
      'postExperimentDuration': ?postExperimentDuration,
      'preExperimentDuration': ?preExperimentDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSources: pulumi.decodeOptionalObjectInput(
        map['dataSources'],
        ExperimentTemplateExperimentReportConfigurationDataSources.fromMap,
      ),
      outputs: pulumi.decodeOptionalObjectInput(
        map['outputs'],
        ExperimentTemplateExperimentReportConfigurationOutputs.fromMap,
      ),
      postExperimentDuration: pulumi.decodeOptionalInput(
        map['postExperimentDuration'],
        pulumi.decodeString,
      ),
      preExperimentDuration: pulumi.decodeOptionalInput(
        map['preExperimentDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
