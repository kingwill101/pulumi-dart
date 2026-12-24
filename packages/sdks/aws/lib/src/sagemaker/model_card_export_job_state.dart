// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_card_export_job_export_artifact.dart';
import 'model_card_export_job_output_config.dart';
import 'model_card_export_job_timeouts.dart';

/// Input properties used for looking up and filtering ModelCardExportJob resources.
class const ModelCardExportJobState({
  /// Exported model card artifacts.
  final pulumi.Input<List<ModelCardExportJobExportArtifact>?>? exportArtifacts,

  /// ARN of the model card export job.
  final pulumi.Input<String?>? modelCardExportJobArn,

  /// Name of the model card export job.
  final pulumi.Input<String?>? modelCardExportJobName,

  /// Name of the model card.
  final pulumi.Input<String?>? modelCardName,
  final pulumi.Input<int?>? modelCardVersion,

  /// Export output details. Fields are documented below.
  final pulumi.Input<ModelCardExportJobOutputConfig?>? outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration
  final pulumi.Input<String?>? region,
  final pulumi.Input<ModelCardExportJobTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ModelCardExportJobExportArtifact>,
            List<Map<String, dynamic>>
          >(
            exportArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ModelCardExportJobExportArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modelCardExportJobArn': ?modelCardExportJobArn,
      'modelCardExportJobName': ?modelCardExportJobName,
      'modelCardName': ?modelCardName,
      'modelCardVersion': ?modelCardVersion,
      'outputConfig':
          ?pulumi.Input.mapOptionalInputValue<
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
      exportArtifacts: pulumi.decodeOptionalInput(
        map['exportArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ModelCardExportJobExportArtifact.fromMap,
        ),
      ),
      modelCardExportJobArn: pulumi.decodeOptionalInput(
        map['modelCardExportJobArn'],
        pulumi.decodeString,
      ),
      modelCardExportJobName: pulumi.decodeOptionalInput(
        map['modelCardExportJobName'],
        pulumi.decodeString,
      ),
      modelCardName: pulumi.decodeOptionalInput(
        map['modelCardName'],
        pulumi.decodeString,
      ),
      modelCardVersion: pulumi.decodeOptionalInput(
        map['modelCardVersion'],
        pulumi.decodeInt,
      ),
      outputConfig: pulumi.decodeOptionalObjectInput(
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
