// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of a custom Compute Engine virtual machine image for starting a notebook instance with the environment installed directly on the VM.
class const VmImage({
  /// Use this VM image family to find the image; the newest image in this family will be used.
  final pulumi.Input<String?>? imageFamily,

  /// Use VM image name to find the image.
  final pulumi.Input<String?>? imageName,

  /// The name of the Google Cloud project that this VM image belongs to. Format: `{project_id}`
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageFamily': ?imageFamily,
      'imageName': ?imageName,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageFamily: pulumi.decodeOptionalInput(
        map['imageFamily'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
