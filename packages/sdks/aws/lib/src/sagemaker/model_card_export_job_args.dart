// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_card_export_job_output_config.dart';
import 'model_card_export_job_timeouts.dart';

/// {@template pulumi_sagemaker_model_card_export_job_model_card_export_job_args_doc}
/// The set of arguments for ModelCardExportJob.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_model_card_export_job_model_card_export_job_args_doc}
class const ModelCardExportJobArgs({
  /// Name of the model card export job.
  required final pulumi.Input<String> modelCardExportJobName,

  /// Name of the model card.
  required final pulumi.Input<String> modelCardName,
  final pulumi.Input<int?>? modelCardVersion,

  /// Export output details. Fields are documented below.
  required final pulumi.Input<ModelCardExportJobOutputConfig> outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration
  final pulumi.Input<String?>? region,
  final pulumi.Input<ModelCardExportJobTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelCardExportJobName': modelCardExportJobName,
      'modelCardName': modelCardName,
      'modelCardVersion': ?modelCardVersion,
      'outputConfig':
          pulumi.Input.mapInputValue<
            ModelCardExportJobOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ModelCardExportJobTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelCardExportJobName: pulumi.decodeInput(
        map['modelCardExportJobName'],
        pulumi.decodeString,
      ),
      modelCardName: pulumi.decodeInput(
        map['modelCardName'],
        pulumi.decodeString,
      ),
      modelCardVersion: pulumi.decodeOptionalInput(
        map['modelCardVersion'],
        pulumi.decodeInt,
      ),
      outputConfig: pulumi.decodeObjectInput(
        map['outputConfig'],
        ModelCardExportJobOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ModelCardExportJobTimeouts.fromMap,
      ),
    );
  }
}
