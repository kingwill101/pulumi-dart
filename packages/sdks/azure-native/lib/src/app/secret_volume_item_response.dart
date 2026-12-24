// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret to be added to volume.
class const SecretVolumeItemResponse({
  /// Path to project secret to. If no path is provided, path defaults to name of secret listed in secretRef.
  final pulumi.Input<String?>? path,

  /// Name of the Container App secret from which to pull the secret value.
  final pulumi.Input<String?>? secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'secretRef': ?secretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalInput(
        map['secretRef'],
        pulumi.decodeString,
      ),
    );
  }
}
