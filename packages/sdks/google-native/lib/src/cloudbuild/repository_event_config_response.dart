// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pull_request_filter_response.dart';
import 'push_filter_response.dart';

/// The configuration of a trigger that creates a build whenever an event from Repo API is received.
class const RepositoryEventConfigResponse({
  /// Filter to match changes in pull requests.
  required final pulumi.Input<PullRequestFilterResponse> pullRequest,

  /// Filter to match changes in refs like branches, tags.
  required final pulumi.Input<PushFilterResponse> push,

  /// The resource name of the Repo API resource.
  required final pulumi.Input<String> repository,

  /// The type of the SCM vendor the repository points to.
  required final pulumi.Input<String> repositoryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'repository': repository,
      'repositoryType': repositoryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullRequest: pulumi.decodeObjectInput(
        map['pullRequest'],
        PullRequestFilterResponse.fromMap,
      ),
      push: pulumi.decodeObjectInput(map['push'], PushFilterResponse.fromMap),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      repositoryType: pulumi.decodeInput(
        map['repositoryType'],
        pulumi.decodeString,
      ),
    );
  }
}
