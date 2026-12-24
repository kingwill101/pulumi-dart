// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_training_pipeline_model_to_upload_container_spec_startup_probe_exec.dart';

class const AiTrainingPipelineModelToUploadContainerSpecStartupProbe({
  /// ExecAction specifies a command to execute.
  /// Structure is documented below.
  final pulumi.Input<
    AiTrainingPipelineModelToUploadContainerSpecStartupProbeExec?
  >?
  exec,

  /// How often (in seconds) to perform the probe.
  final pulumi.Input<int?>? periodSeconds,

  /// Number of seconds after which the probe times out.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadContainerSpecStartupProbeExec,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'periodSeconds': ?periodSeconds,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        AiTrainingPipelineModelToUploadContainerSpecStartupProbeExec.fromMap,
      ),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
