// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitLabRepositoryId identifies a specific repository hosted on GitLab.com or GitLabEnterprise
class const GitLabRepositoryIdResponse({
  /// The ID of the webhook that was created for receiving events from this repo. We only create and manage a single webhook for each repo.
  required final pulumi.Input<int> webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'webhookId': webhookId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeInt),
    );
  }
}
