// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of a container image for starting a notebook instance with the environment installed in a container.
class const ContainerImageResponseNotebooksV2({
  /// The path to the container image repository. For example: `gcr.io/{project_id}/{image_name}`
  required final pulumi.Input<String> repository,

  /// Optional. The tag of the container image. If not specified, this defaults to the latest tag.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repository': repository, 'tag': tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
