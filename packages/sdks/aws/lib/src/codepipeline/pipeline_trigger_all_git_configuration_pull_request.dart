// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_trigger_all_git_configuration_pull_request_branch.dart';
import 'pipeline_trigger_all_git_configuration_pull_request_file_path.dart';

class const PipelineTriggerAllGitConfigurationPullRequest({
  /// The field that specifies to filter on branches for the pull request trigger configuration. A `branches` block is documented below.
  final pulumi.Input<
    List<PipelineTriggerAllGitConfigurationPullRequestBranch>?
  >?
  branches,

  /// A list that specifies which pull request events to filter on (opened, updated, closed) for the trigger configuration. Possible values are `OPEN`, `UPDATED ` and `CLOSED`.
  final pulumi.Input<List<String>?>? events,

  /// The field that specifies to filter on file paths for the pull request trigger configuration. A `filePaths` block is documented below.
  final pulumi.Input<
    List<PipelineTriggerAllGitConfigurationPullRequestFilePath>?
  >?
  filePaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAllGitConfigurationPullRequestBranch>,
            List<Map<String, dynamic>>
          >(
            branches,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAllGitConfigurationPullRequestBranch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'events': ?events,
      'filePaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAllGitConfigurationPullRequestFilePath>,
            List<Map<String, dynamic>>
          >(
            filePaths,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAllGitConfigurationPullRequestFilePath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeOptionalInput(
        map['branches'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineTriggerAllGitConfigurationPullRequestBranch.fromMap,
        ),
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filePaths: pulumi.decodeOptionalInput(
        map['filePaths'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineTriggerAllGitConfigurationPullRequestFilePath.fromMap,
        ),
      ),
    );
  }
}
