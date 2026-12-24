// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_experiment_report_configuration_outputs_s3_configuration.dart';

class const ExperimentTemplateExperimentReportConfigurationOutputs({
  /// Data sources for the experiment report. See below.
  final pulumi.Input<
    ExperimentTemplateExperimentReportConfigurationOutputsS3Configuration?
  >?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateExperimentReportConfigurationOutputsS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        ExperimentTemplateExperimentReportConfigurationOutputsS3Configuration
            .fromMap,
      ),
    );
  }
}
