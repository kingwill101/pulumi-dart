// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_trigger_git_configuration_pull_request_branches.dart';
import 'pipeline_trigger_git_configuration_pull_request_file_paths.dart';

class const PipelineTriggerGitConfigurationPullRequest({
  /// The field that specifies to filter on branches for the pull request trigger configuration. A `branches` block is documented below.
  final pulumi.Input<PipelineTriggerGitConfigurationPullRequestBranches?>?
  branches,

  /// A list that specifies which pull request events to filter on (opened, updated, closed) for the trigger configuration. Possible values are `OPEN`, `UPDATED ` and `CLOSED`.
  final pulumi.Input<List<String>?>? events,

  /// The field that specifies to filter on file paths for the pull request trigger configuration. A `filePaths` block is documented below.
  final pulumi.Input<PipelineTriggerGitConfigurationPullRequestFilePaths?>?
  filePaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineTriggerGitConfigurationPullRequestBranches,
            Map<String, dynamic>
          >(branches, (value) => value.toMap()),
      'events': ?events,
      'filePaths':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineTriggerGitConfigurationPullRequestFilePaths,
            Map<String, dynamic>
          >(filePaths, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeOptionalObjectInput(
        map['branches'],
        PipelineTriggerGitConfigurationPullRequestBranches.fromMap,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filePaths: pulumi.decodeOptionalObjectInput(
        map['filePaths'],
        PipelineTriggerGitConfigurationPullRequestFilePaths.fromMap,
      ),
    );
  }
}
