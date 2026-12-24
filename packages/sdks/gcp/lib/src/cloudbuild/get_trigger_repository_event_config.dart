// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_repository_event_config_pull_request.dart';
import 'get_trigger_repository_event_config_push.dart';

class const GetTriggerRepositoryEventConfig({
  /// Contains filter properties for matching Pull Requests.
  required final pulumi.Input<List<GetTriggerRepositoryEventConfigPullRequest>>
  pullRequests,

  /// Contains filter properties for matching git pushes.
  required final pulumi.Input<List<GetTriggerRepositoryEventConfigPush>> pushes,

  /// The resource name of the Repo API resource.
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullRequests':
          pulumi.Input.mapInputValue<
            List<GetTriggerRepositoryEventConfigPullRequest>,
            List<Map<String, dynamic>>
          >(
            pullRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerRepositoryEventConfigPullRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushes':
          pulumi.Input.mapInputValue<
            List<GetTriggerRepositoryEventConfigPush>,
            List<Map<String, dynamic>>
          >(
            pushes,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerRepositoryEventConfigPush,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'repository': repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullRequests: pulumi.decodeInput(
        map['pullRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerRepositoryEventConfigPullRequest.fromMap,
        ),
      ),
      pushes: pulumi.decodeInput(
        map['pushes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerRepositoryEventConfigPush.fromMap,
        ),
      ),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
