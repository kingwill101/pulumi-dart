// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectSecondarySourceGitSubmodulesConfig({
  /// Whether to fetch Git submodules for the AWS CodeBuild build project.
  required final pulumi.Input<bool> fetchSubmodules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fetchSubmodules': fetchSubmodules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fetchSubmodules: pulumi.decodeInput(
        map['fetchSubmodules'],
        pulumi.decodeBool,
      ),
    );
  }
}
