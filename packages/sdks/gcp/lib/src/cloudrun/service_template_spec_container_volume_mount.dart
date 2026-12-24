// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTemplateSpecContainerVolumeMount({
  /// Path within the container at which the volume should be mounted.  Must
  /// not contain ':'.
  required final pulumi.Input<String> mountPath,

  /// This must match the Name of a Volume.
  required final pulumi.Input<String> name,

  /// Path within the volume from which the container's volume should be mounted.
  final pulumi.Input<String?>? subPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'name': name,
      'subPath': ?subPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subPath: pulumi.decodeOptionalInput(map['subPath'], pulumi.decodeString),
    );
  }
}
