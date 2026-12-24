// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGceSetupVmImage({
  /// Optional. Use this VM image family to find the image; the newest
  /// image in this family will be used.
  final pulumi.Input<String?>? family,

  /// Optional. Use VM image name to find the image.
  final pulumi.Input<String?>? name,

  /// The name of the Google Cloud project that this VM image belongs to.
  /// Format: {project_id}
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'family': ?family,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
