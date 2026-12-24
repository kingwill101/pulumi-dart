// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecStaticSiteGit({
  /// The name of the branch to use.
  final pulumi.Input<String?>? branch,

  /// The clone URL of the repo.
  final pulumi.Input<String?>? repoCloneUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'branch': ?branch, 'repoCloneUrl': ?repoCloneUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      repoCloneUrl: pulumi.decodeOptionalInput(
        map['repoCloneUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
