// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_developer_connect_event_config_pull_request.dart';
import 'get_trigger_developer_connect_event_config_push.dart';

class const GetTriggerDeveloperConnectEventConfig({
  /// The Developer Connect Git repository link, formatted as 'projects/*/locations/*/connections/*/gitRepositoryLink/*'.
  required final pulumi.Input<String> gitRepositoryLink,

  /// The type of DeveloperConnect GitRepositoryLink.
  required final pulumi.Input<String> gitRepositoryLinkType,

  /// Filter to match changes in pull requests.
  required final pulumi.Input<
    List<GetTriggerDeveloperConnectEventConfigPullRequest>
  >
  pullRequests,

  /// Filter to match changes in refs like branches and tags.
  required final pulumi.Input<List<GetTriggerDeveloperConnectEventConfigPush>>
  pushes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitRepositoryLink': gitRepositoryLink,
      'gitRepositoryLinkType': gitRepositoryLinkType,
      'pullRequests':
          pulumi.Input.mapInputValue<
            List<GetTriggerDeveloperConnectEventConfigPullRequest>,
            List<Map<String, dynamic>>
          >(
            pullRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerDeveloperConnectEventConfigPullRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushes':
          pulumi.Input.mapInputValue<
            List<GetTriggerDeveloperConnectEventConfigPush>,
            List<Map<String, dynamic>>
          >(
            pushes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerDeveloperConnectEventConfigPush,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitRepositoryLink: pulumi.decodeInput(
        map['gitRepositoryLink'],
        pulumi.decodeString,
      ),
      gitRepositoryLinkType: pulumi.decodeInput(
        map['gitRepositoryLinkType'],
        pulumi.decodeString,
      ),
      pullRequests: pulumi.decodeInput(
        map['pullRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerDeveloperConnectEventConfigPullRequest.fromMap,
        ),
      ),
      pushes: pulumi.decodeInput(
        map['pushes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerDeveloperConnectEventConfigPush.fromMap,
        ),
      ),
    );
  }
}
