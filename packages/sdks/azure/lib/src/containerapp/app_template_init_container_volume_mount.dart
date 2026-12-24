// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppTemplateInitContainerVolumeMount({
  /// The name of the Volume to be mounted in the container.
  required final pulumi.Input<String> name,

  /// The path in the container at which to mount this volume.
  required final pulumi.Input<String> path,

  /// The sub path of the volume to be mounted in the container.
  final pulumi.Input<String?>? subPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'path': path, 'subPath': ?subPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      subPath: pulumi.decodeOptionalInput(map['subPath'], pulumi.decodeString),
    );
  }
}
