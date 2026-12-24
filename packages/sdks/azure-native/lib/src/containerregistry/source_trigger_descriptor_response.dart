// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source trigger that caused a run.
class const SourceTriggerDescriptorResponse({
  /// The branch name in the repository.
  final pulumi.Input<String?>? branchName,

  /// The unique ID that identifies a commit.
  final pulumi.Input<String?>? commitId,

  /// The event type of the trigger.
  final pulumi.Input<String?>? eventType,

  /// The unique ID of the trigger.
  final pulumi.Input<String?>? id,

  /// The source control provider type.
  final pulumi.Input<String?>? providerType,

  /// The unique ID that identifies pull request.
  final pulumi.Input<String?>? pullRequestId,

  /// The repository URL.
  final pulumi.Input<String?>? repositoryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'commitId': ?commitId,
      'eventType': ?eventType,
      'id': ?id,
      'providerType': ?providerType,
      'pullRequestId': ?pullRequestId,
      'repositoryUrl': ?repositoryUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      commitId: pulumi.decodeOptionalInput(
        map['commitId'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeOptionalInput(
        map['eventType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      pullRequestId: pulumi.decodeOptionalInput(
        map['pullRequestId'],
        pulumi.decodeString,
      ),
      repositoryUrl: pulumi.decodeOptionalInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
