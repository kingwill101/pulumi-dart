// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionVolumeHost({
  /// Path on the host container instance that is presented to the container. If not set, ECS will create a non-persistent data volume that starts empty and is deleted after the task has finished.
  final pulumi.Input<String?>? sourcePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourcePath': ?sourcePath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourcePath: pulumi.decodeOptionalInput(
        map['sourcePath'],
        pulumi.decodeString,
      ),
    );
  }
}
