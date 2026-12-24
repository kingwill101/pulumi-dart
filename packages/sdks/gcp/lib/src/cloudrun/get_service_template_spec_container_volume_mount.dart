// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceTemplateSpecContainerVolumeMount({
  /// Path within the container at which the volume should be mounted.  Must
  /// not contain ':'.
  required final pulumi.Input<String> mountPath,

  /// Name must be unique within a Google Cloud project and region.
  /// Is required when creating resources. Name is primarily intended
  /// for creation idempotence and configuration definition. Cannot be updated.
  /// More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  required final pulumi.Input<String> name,

  /// Path within the volume from which the container's volume should be mounted.
  required final pulumi.Input<String> subPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'name': name,
      'subPath': subPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subPath: pulumi.decodeInput(map['subPath'], pulumi.decodeString),
    );
  }
}
