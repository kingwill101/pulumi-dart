// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_action.dart';
import 'experiment_template_experiment_options.dart';
import 'experiment_template_experiment_report_configuration.dart';
import 'experiment_template_log_configuration.dart';
import 'experiment_template_stop_condition.dart';
import 'experiment_template_target.dart';

/// Input properties used for looking up and filtering ExperimentTemplate resources.
class const ExperimentTemplateState({
  /// Action to be performed during an experiment. See below.
  final pulumi.Input<List<ExperimentTemplateAction>?>? actions,

  /// Description for the experiment template.
  final pulumi.Input<String?>? description,

  /// Experiment options for the experiment template. See experimentOptions below for more details!
  final pulumi.Input<ExperimentTemplateExperimentOptions?>? experimentOptions,

  /// Configuration for [experiment reporting](https://docs.aws.amazon.com/fis/latest/userguide/experiment-report-configuration.html). See below.
  final pulumi.Input<ExperimentTemplateExperimentReportConfiguration?>?
  experimentReportConfiguration,

  /// Configuration for experiment logging. See below.
  final pulumi.Input<ExperimentTemplateLogConfiguration?>? logConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role that grants the AWS FIS service permission to perform service actions on your behalf.
  final pulumi.Input<String?>? roleArn,

  /// When an ongoing experiment should be stopped. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<ExperimentTemplateStopCondition>?>? stopConditions,

  /// Key-value mapping of tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Target of an action. See below.
  final pulumi.Input<List<ExperimentTemplateTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'experimentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateExperimentOptions,
            Map<String, dynamic>
          >(experimentOptions, (value) => value.toMap()),
      'experimentReportConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateExperimentReportConfiguration,
            Map<String, dynamic>
          >(experimentReportConfiguration, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'stopConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateStopCondition>,
            List<Map<String, dynamic>>
          >(
            stopConditions,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateStopCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, ExperimentTemplateAction.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      experimentOptions: pulumi.decodeOptionalObjectInput(
        map['experimentOptions'],
        ExperimentTemplateExperimentOptions.fromMap,
      ),
      experimentReportConfiguration: pulumi.decodeOptionalObjectInput(
        map['experimentReportConfiguration'],
        ExperimentTemplateExperimentReportConfiguration.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        ExperimentTemplateLogConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      stopConditions: pulumi.decodeOptionalInput(
        map['stopConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentTemplateStopCondition.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, ExperimentTemplateTarget.fromMap),
      ),
    );
  }
}
