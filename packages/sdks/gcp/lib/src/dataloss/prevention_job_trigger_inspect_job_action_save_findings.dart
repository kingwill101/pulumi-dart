// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_action_save_findings_output_config.dart';

class const PreventionJobTriggerInspectJobActionSaveFindings({
  /// Information on where to store output
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobActionSaveFindingsOutputConfig
  >
  outputConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outputConfig':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobActionSaveFindingsOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputConfig: pulumi.decodeObjectInput(
        map['outputConfig'],
        PreventionJobTriggerInspectJobActionSaveFindingsOutputConfig.fromMap,
      ),
    );
  }
}
