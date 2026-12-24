// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_action.dart';
import 'prevention_job_trigger_inspect_job_inspect_config.dart';
import 'prevention_job_trigger_inspect_job_storage_config.dart';

class const PreventionJobTriggerInspectJob({
  /// Configuration block for the actions to execute on the completion of a job. Can be specified multiple times, but only one for each type. Each action block supports fields documented below. This argument is processed in attribute-as-blocks mode.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionJobTriggerInspectJobAction>?>? actions,

  /// The core content of the template.
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJobInspectConfig?>?
  inspectConfig,

  /// The name of the template to run when this job is triggered.
  final pulumi.Input<String?>? inspectTemplateName,

  /// Information on where to inspect
  /// Structure is documented below.
  required final pulumi.Input<PreventionJobTriggerInspectJobStorageConfig>
  storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerInspectJobAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inspectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobInspectConfig,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'inspectTemplateName': ?inspectTemplateName,
      'storageConfig':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobStorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobAction.fromMap,
        ),
      ),
      inspectConfig: pulumi.decodeOptionalObjectInput(
        map['inspectConfig'],
        PreventionJobTriggerInspectJobInspectConfig.fromMap,
      ),
      inspectTemplateName: pulumi.decodeOptionalInput(
        map['inspectTemplateName'],
        pulumi.decodeString,
      ),
      storageConfig: pulumi.decodeObjectInput(
        map['storageConfig'],
        PreventionJobTriggerInspectJobStorageConfig.fromMap,
      ),
    );
  }
}
