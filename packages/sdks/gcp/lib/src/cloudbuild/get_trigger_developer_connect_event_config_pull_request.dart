// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerDeveloperConnectEventConfigPullRequest({
  /// Regex of branches to match.
  required final pulumi.Input<String> branch,

  /// Configure builds to run whether a repository owner or collaborator need to comment '/gcbrun'. Possible values: ["COMMENTS_DISABLED", "COMMENTS_ENABLED", "COMMENTS_ENABLED_FOR_EXTERNAL_CONTRIBUTORS_ONLY"]
  required final pulumi.Input<String> commentControl,

  /// If true, branches that do NOT match the gitRef will trigger a build.
  required final pulumi.Input<bool> invertRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'commentControl': commentControl,
      'invertRegex': invertRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      commentControl: pulumi.decodeInput(
        map['commentControl'],
        pulumi.decodeString,
      ),
      invertRegex: pulumi.decodeInput(map['invertRegex'], pulumi.decodeBool),
    );
  }
}
