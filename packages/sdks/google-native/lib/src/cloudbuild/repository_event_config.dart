// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pull_request_filter.dart';
import 'push_filter.dart';

/// The configuration of a trigger that creates a build whenever an event from Repo API is received.
class const RepositoryEventConfig({
  /// Filter to match changes in pull requests.
  final pulumi.Input<PullRequestFilter?>? pullRequest,

  /// Filter to match changes in refs like branches, tags.
  final pulumi.Input<PushFilter?>? push,

  /// The resource name of the Repo API resource.
  final pulumi.Input<String?>? repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullRequest: pulumi.decodeOptionalObjectInput(
        map['pullRequest'],
        PullRequestFilter.fromMap,
      ),
      push: pulumi.decodeOptionalObjectInput(map['push'], PushFilter.fromMap),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
