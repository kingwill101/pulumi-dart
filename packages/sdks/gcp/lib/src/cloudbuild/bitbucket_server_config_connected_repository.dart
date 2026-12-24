// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BitbucketServerConfigConnectedRepository({
  /// Identifier for the project storing the repository.
  required final pulumi.Input<String> projectKey,

  /// Identifier for the repository.
  required final pulumi.Input<String> repoSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectKey': projectKey, 'repoSlug': repoSlug};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectKey: pulumi.decodeInput(map['projectKey'], pulumi.decodeString),
      repoSlug: pulumi.decodeInput(map['repoSlug'], pulumi.decodeString),
    );
  }
}
