// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecSourceCodeSpecDeveloperConnectSourceConfig({
  /// Directory, relative to the source root, in which to run the build.
  required final pulumi.Input<String> dir,

  /// The Developer Connect Git repository link, formatted as projects/*/locations/*/connections/*/gitRepositoryLink/*.
  required final pulumi.Input<String> gitRepositoryLink,

  /// The revision to fetch from the Git repository such as a branch, a tag, a commit SHA, or any Git ref.
  required final pulumi.Input<String> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dir': dir,
      'gitRepositoryLink': gitRepositoryLink,
      'revision': revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      gitRepositoryLink: pulumi.decodeInput(
        map['gitRepositoryLink'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
    );
  }
}
