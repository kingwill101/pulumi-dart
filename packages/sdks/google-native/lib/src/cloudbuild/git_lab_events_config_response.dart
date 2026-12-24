// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_lab_config_response.dart';
import 'pull_request_filter_response.dart';
import 'push_filter_response.dart';

/// GitLabEventsConfig describes the configuration of a trigger that creates a build whenever a GitLab event is received.
class const GitLabEventsConfigResponse({
  /// The GitLabConfig specified in the gitlab_config_resource field.
  required final pulumi.Input<GitLabConfigResponse> gitlabConfig,

  /// The GitLab config resource that this trigger config maps to.
  required final pulumi.Input<String> gitlabConfigResource,

  /// Namespace of the GitLab project.
  required final pulumi.Input<String> projectNamespace,

  /// Filter to match changes in pull requests.
  required final pulumi.Input<PullRequestFilterResponse> pullRequest,

  /// Filter to match changes in refs like branches, tags.
  required final pulumi.Input<PushFilterResponse> push,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitlabConfig':
          pulumi.Input.mapInputValue<
            GitLabConfigResponse,
            Map<String, dynamic>
          >(gitlabConfig, (value) => value.toMap()),
      'gitlabConfigResource': gitlabConfigResource,
      'projectNamespace': projectNamespace,
      'pullRequest':
          pulumi.Input.mapInputValue<
            PullRequestFilterResponse,
            Map<String, dynamic>
          >(pullRequest, (value) => value.toMap()),
      'push':
          pulumi.Input.mapInputValue<PushFilterResponse, Map<String, dynamic>>(
            push,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitlabConfig: pulumi.decodeObjectInput(
        map['gitlabConfig'],
        GitLabConfigResponse.fromMap,
      ),
      gitlabConfigResource: pulumi.decodeInput(
        map['gitlabConfigResource'],
        pulumi.decodeString,
      ),
      projectNamespace: pulumi.decodeInput(
        map['projectNamespace'],
        pulumi.decodeString,
      ),
      pullRequest: pulumi.decodeObjectInput(
        map['pullRequest'],
        PullRequestFilterResponse.fromMap,
      ),
      push: pulumi.decodeObjectInput(map['push'], PushFilterResponse.fromMap),
    );
  }
}
