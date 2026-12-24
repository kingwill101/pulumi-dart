// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookExecutionWorkbenchRuntimeCustomContainerImage({
  /// The path to the container image repository.
  /// For example: gcr.io/{project_id}/{imageName}
  required final pulumi.Input<String> repository,

  /// The tag of the container image. If not specified, this defaults to the latest tag.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repository': repository, 'tag': ?tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
