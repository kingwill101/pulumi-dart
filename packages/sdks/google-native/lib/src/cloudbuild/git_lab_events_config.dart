// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pull_request_filter.dart';
import 'push_filter.dart';

/// GitLabEventsConfig describes the configuration of a trigger that creates a build whenever a GitLab event is received.
class const GitLabEventsConfig({
  /// The GitLab config resource that this trigger config maps to.
  final pulumi.Input<String?>? gitlabConfigResource,

  /// Namespace of the GitLab project.
  final pulumi.Input<String?>? projectNamespace,

  /// Filter to match changes in pull requests.
  final pulumi.Input<PullRequestFilter?>? pullRequest,

  /// Filter to match changes in refs like branches, tags.
  final pulumi.Input<PushFilter?>? push,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitlabConfigResource': ?gitlabConfigResource,
      'projectNamespace': ?projectNamespace,
      'pullRequest':
          ?pulumi.Input.mapOptionalInputValue<
            PullRequestFilter,
            Map<String, dynamic>
          >(pullRequest, (value) => value.toMap()),
      'push':
          ?pulumi.Input.mapOptionalInputValue<PushFilter, Map<String, dynamic>>(
            push,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitlabConfigResource: pulumi.decodeOptionalInput(
        map['gitlabConfigResource'],
        pulumi.decodeString,
      ),
      projectNamespace: pulumi.decodeOptionalInput(
        map['projectNamespace'],
        pulumi.decodeString,
      ),
      pullRequest: pulumi.decodeOptionalObjectInput(
        map['pullRequest'],
        PullRequestFilter.fromMap,
      ),
      push: pulumi.decodeOptionalObjectInput(map['push'], PushFilter.fromMap),
    );
  }
}
