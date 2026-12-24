// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionEksPropertiesPodPropertiesVolumeHostPath({
  /// Path of the file or directory on the host to mount into containers on the pod.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(path: pulumi.decodeInput(map['path'], pulumi.decodeString));
  }
}
