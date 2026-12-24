// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pull_request_filter_response.dart';
import 'push_filter_response.dart';

/// GitHubEventsConfig describes the configuration of a trigger that creates a build whenever a GitHub event is received.
class const GitHubEventsConfigResponse({
  /// Optional. The resource name of the github enterprise config that should be applied to this installation. For example: "projects/{$project_id}/locations/{$location_id}/githubEnterpriseConfigs/{$config_id}"
  required final pulumi.Input<String> enterpriseConfigResourceName,

  /// The installationID that emits the GitHub event.
  required final pulumi.Input<String> installationId,

  /// Name of the repository. For example: The name for https://github.com/googlecloudplatform/cloud-builders is "cloud-builders".
  required final pulumi.Input<String> name,

  /// Owner of the repository. For example: The owner for https://github.com/googlecloudplatform/cloud-builders is "googlecloudplatform".
  required final pulumi.Input<String> owner,

  /// filter to match changes in pull requests.
  required final pulumi.Input<PullRequestFilterResponse> pullRequest,

  /// filter to match changes in refs like branches, tags.
  required final pulumi.Input<PushFilterResponse> push,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseConfigResourceName': enterpriseConfigResourceName,
      'installationId': installationId,
      'name': name,
      'owner': owner,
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
      enterpriseConfigResourceName: pulumi.decodeInput(
        map['enterpriseConfigResourceName'],
        pulumi.decodeString,
      ),
      installationId: pulumi.decodeInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      pullRequest: pulumi.decodeObjectInput(
        map['pullRequest'],
        PullRequestFilterResponse.fromMap,
      ),
      push: pulumi.decodeObjectInput(map['push'], PushFilterResponse.fromMap),
    );
  }
}
