// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_repository_event_config_pull_request.dart';
import 'trigger_repository_event_config_push.dart';

class const TriggerRepositoryEventConfig({
  /// Contains filter properties for matching Pull Requests.
  /// Structure is documented below.
  final pulumi.Input<TriggerRepositoryEventConfigPullRequest?>? pullRequest,

  /// Contains filter properties for matching git pushes.
  /// Structure is documented below.
  final pulumi.Input<TriggerRepositoryEventConfigPush?>? push,

  /// The resource name of the Repo API resource.
  final pulumi.Input<String?>? repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullRequest':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerRepositoryEventConfigPullRequest,
            Map<String, dynamic>
          >(pullRequest, (value) => value.toMap()),
      'push':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerRepositoryEventConfigPush,
            Map<String, dynamic>
          >(push, (value) => value.toMap()),
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullRequest: pulumi.decodeOptionalObjectInput(
        map['pullRequest'],
        TriggerRepositoryEventConfigPullRequest.fromMap,
      ),
      push: pulumi.decodeOptionalObjectInput(
        map['push'],
        TriggerRepositoryEventConfigPush.fromMap,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
