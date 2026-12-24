// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of a custom Compute Engine virtual machine image for starting a notebook instance with the environment installed directly on the VM.
class const VmImageResponseNotebooksV2({
  /// Optional. Use this VM image family to find the image; the newest image in this family will be used.
  required final pulumi.Input<String> family,

  /// Optional. Use VM image name to find the image.
  required final pulumi.Input<String> name,

  /// The name of the Google Cloud project that this VM image belongs to. Format: `{project_id}`
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': family,
      'name': name,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
