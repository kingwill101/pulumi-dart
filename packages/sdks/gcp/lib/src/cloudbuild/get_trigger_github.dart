// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_github_pull_request.dart';
import 'get_trigger_github_push.dart';

class const GetTriggerGithub({
  /// The resource name of the github enterprise config that should be applied to this installation.
  /// For example: "projects/{$projectId}/locations/{$locationId}/githubEnterpriseConfigs/{$configId}"
  required final pulumi.Input<String> enterpriseConfigResourceName,

  /// Name of the repository. For example: The name for
  /// https://github.com/googlecloudplatform/cloud-builders is "cloud-builders".
  required final pulumi.Input<String> name,

  /// Owner of the repository. For example: The owner for
  /// https://github.com/googlecloudplatform/cloud-builders is "googlecloudplatform".
  required final pulumi.Input<String> owner,

  /// filter to match changes in pull requests. Specify only one of 'pull_request' or 'push'.
  required final pulumi.Input<List<GetTriggerGithubPullRequest>> pullRequests,

  /// filter to match changes in refs, like branches or tags. Specify only one of 'pull_request' or 'push'.
  required final pulumi.Input<List<GetTriggerGithubPush>> pushes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterpriseConfigResourceName': enterpriseConfigResourceName,
      'name': name,
      'owner': owner,
      'pullRequests':
          pulumi.Input.mapInputValue<
            List<GetTriggerGithubPullRequest>,
            List<Map<String, dynamic>>
          >(
            pullRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerGithubPullRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushes':
          pulumi.Input.mapInputValue<
            List<GetTriggerGithubPush>,
            List<Map<String, dynamic>>
          >(
            pushes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerGithubPush,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enterpriseConfigResourceName: pulumi.decodeInput(
        map['enterpriseConfigResourceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      pullRequests: pulumi.decodeInput(
        map['pullRequests'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerGithubPullRequest.fromMap),
      ),
      pushes: pulumi.decodeInput(
        map['pushes'],
        (value) => pulumi.decodeObjectList(value, GetTriggerGithubPush.fromMap),
      ),
    );
  }
}
