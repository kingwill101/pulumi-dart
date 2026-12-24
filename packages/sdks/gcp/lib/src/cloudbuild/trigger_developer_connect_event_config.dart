// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_developer_connect_event_config_pull_request.dart';
import 'trigger_developer_connect_event_config_push.dart';

class const TriggerDeveloperConnectEventConfig({
  /// The Developer Connect Git repository link, formatted as `projects/*/locations/*/connections/*/gitRepositoryLink/*`.
  required final pulumi.Input<String> gitRepositoryLink,

  /// (Output)
  /// The type of DeveloperConnect GitRepositoryLink.
  final pulumi.Input<String?>? gitRepositoryLinkType,

  /// Filter to match changes in pull requests.
  /// Structure is documented below.
  final pulumi.Input<TriggerDeveloperConnectEventConfigPullRequest?>?
  pullRequest,

  /// Filter to match changes in refs like branches and tags.
  /// Structure is documented below.
  final pulumi.Input<TriggerDeveloperConnectEventConfigPush?>? push,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitRepositoryLink': gitRepositoryLink,
      'gitRepositoryLinkType': ?gitRepositoryLinkType,
      'pullRequest':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDeveloperConnectEventConfigPullRequest,
            Map<String, dynamic>
          >(pullRequest, (value) => value.toMap()),
      'push':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDeveloperConnectEventConfigPush,
            Map<String, dynamic>
          >(push, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitRepositoryLink: pulumi.decodeInput(
        map['gitRepositoryLink'],
        pulumi.decodeString,
      ),
      gitRepositoryLinkType: pulumi.decodeOptionalInput(
        map['gitRepositoryLinkType'],
        pulumi.decodeString,
      ),
      pullRequest: pulumi.decodeOptionalObjectInput(
        map['pullRequest'],
        TriggerDeveloperConnectEventConfigPullRequest.fromMap,
      ),
      push: pulumi.decodeOptionalObjectInput(
        map['push'],
        TriggerDeveloperConnectEventConfigPush.fromMap,
      ),
    );
  }
}
