// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pull_request_filter.dart';
import 'push_filter.dart';

/// GitHubEventsConfig describes the configuration of a trigger that creates a build whenever a GitHub event is received.
class const GitHubEventsConfig({
  /// Optional. The resource name of the github enterprise config that should be applied to this installation. For example: "projects/{$project_id}/locations/{$location_id}/githubEnterpriseConfigs/{$config_id}"
  final pulumi.Input<String?>? enterpriseConfigResourceName,

  /// The installationID that emits the GitHub event.
  final pulumi.Input<String?>? installationId,

  /// Name of the repository. For example: The name for https://github.com/googlecloudplatform/cloud-builders is "cloud-builders".
  final pulumi.Input<String?>? name,

  /// Owner of the repository. For example: The owner for https://github.com/googlecloudplatform/cloud-builders is "googlecloudplatform".
  final pulumi.Input<String?>? owner,

  /// filter to match changes in pull requests.
  final pulumi.Input<PullRequestFilter?>? pullRequest,

  /// filter to match changes in refs like branches, tags.
  final pulumi.Input<PushFilter?>? push,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseConfigResourceName': ?enterpriseConfigResourceName,
      'installationId': ?installationId,
      'name': ?name,
      'owner': ?owner,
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
      enterpriseConfigResourceName: pulumi.decodeOptionalInput(
        map['enterpriseConfigResourceName'],
        pulumi.decodeString,
      ),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      pullRequest: pulumi.decodeOptionalObjectInput(
        map['pullRequest'],
        PullRequestFilter.fromMap,
      ),
      push: pulumi.decodeOptionalObjectInput(map['push'], PushFilter.fromMap),
    );
  }
}
