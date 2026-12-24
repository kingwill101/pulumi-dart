// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BitbucketServerRepositoryId identifies a specific repository hosted on a Bitbucket Server.
class const BitbucketServerRepositoryIdResponse({
  /// Identifier for the project storing the repository.
  required final pulumi.Input<String> projectKey,

  /// Identifier for the repository.
  required final pulumi.Input<String> repoSlug,

  /// The ID of the webhook that was created for receiving events from this repo. We only create and manage a single webhook for each repo.
  required final pulumi.Input<int> webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectKey': projectKey,
      'repoSlug': repoSlug,
      'webhookId': webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectKey: pulumi.decodeInput(map['projectKey'], pulumi.decodeString),
      repoSlug: pulumi.decodeInput(map['repoSlug'], pulumi.decodeString),
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeInt),
    );
  }
}
