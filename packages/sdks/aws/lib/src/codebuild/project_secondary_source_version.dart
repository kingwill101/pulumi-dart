// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectSecondarySourceVersion({
  /// An identifier for a source in the build project.
  required final pulumi.Input<String> sourceIdentifier,

  /// The source version for the corresponding source identifier.
  /// See [AWS docs](https://docs.aws.amazon.com/codebuild/latest/APIReference/API_ProjectSourceVersion.html#CodeBuild-Type-ProjectSourceVersion-sourceVersion)
  /// for more details.
  required final pulumi.Input<String> sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceIdentifier': sourceIdentifier,
      'sourceVersion': sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceIdentifier: pulumi.decodeInput(
        map['sourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceVersion: pulumi.decodeInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
