// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume mount for the Container App.
class const VolumeMountResponse({
  /// Path within the container at which the volume should be mounted.Must not contain ':'.
  final pulumi.Input<String?>? mountPath,

  /// Path within the volume from which the container's volume should be mounted. Defaults to "" (volume's root).
  final pulumi.Input<String?>? subPath,

  /// This must match the Name of a Volume.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': ?mountPath,
      'subPath': ?subPath,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      subPath: pulumi.decodeOptionalInput(map['subPath'], pulumi.decodeString),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
