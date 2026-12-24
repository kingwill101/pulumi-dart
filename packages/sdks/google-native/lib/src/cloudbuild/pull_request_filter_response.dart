// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PullRequestFilter contains filter properties for matching GitHub Pull Requests.
class const PullRequestFilterResponse({
  /// Regex of branches to match. The syntax of the regular expressions accepted is the syntax accepted by RE2 and described at https://github.com/google/re2/wiki/Syntax
  required final pulumi.Input<String> branch,

  /// Configure builds to run whether a repository owner or collaborator need to comment `/gcbrun`.
  required final pulumi.Input<String> commentControl,

  /// If true, branches that do NOT match the git_ref will trigger a build.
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
