// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_trigger_all_git_configuration_pull_request.dart';
import 'pipeline_trigger_all_git_configuration_push.dart';

class const PipelineTriggerAllGitConfiguration({
  /// The field where the repository event that will start the pipeline is specified as pull requests. A `pullRequest` block is documented below.
  final pulumi.Input<List<PipelineTriggerAllGitConfigurationPullRequest>?>?
  pullRequests,

  /// The field where the repository event that will start the pipeline, such as pushing Git tags, is specified with details. A `push` block is documented below.
  final pulumi.Input<List<PipelineTriggerAllGitConfigurationPush>?>? pushes,

  /// The name of the pipeline source action where the trigger configuration, such as Git tags, is specified. The trigger configuration will start the pipeline upon the specified change only.
  final pulumi.Input<String?>? sourceActionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullRequests':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAllGitConfigurationPullRequest>,
            List<Map<String, dynamic>>
          >(
            pullRequests,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAllGitConfigurationPullRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAllGitConfigurationPush>,
            List<Map<String, dynamic>>
          >(
            pushes,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAllGitConfigurationPush,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceActionName': ?sourceActionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullRequests: pulumi.decodeOptionalInput(
        map['pullRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineTriggerAllGitConfigurationPullRequest.fromMap,
        ),
      ),
      pushes: pulumi.decodeOptionalInput(
        map['pushes'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineTriggerAllGitConfigurationPush.fromMap,
        ),
      ),
      sourceActionName: pulumi.decodeOptionalInput(
        map['sourceActionName'],
        pulumi.decodeString,
      ),
    );
  }
}
