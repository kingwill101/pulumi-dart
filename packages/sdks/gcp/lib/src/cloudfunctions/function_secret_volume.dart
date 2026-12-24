// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_secret_volume_version.dart';

class const FunctionSecretVolume({
  /// The path within the container to mount the secret volume. For example, setting the mountPath as "/etc/secrets" would mount the secret value files under the "/etc/secrets" directory. This directory will also be completely shadowed and unavailable to mount any other secrets. Recommended mount paths: "/etc/secrets" Restricted mount paths: "/cloudsql", "/dev/log", "/pod", "/proc", "/var/log".
  required final pulumi.Input<String> mountPath,

  /// Project identifier (due to a known limitation, only project number is supported by this field) of the project that contains the secret. If not set, it will be populated with the function's project, assuming that the secret exists in the same project as of the function.
  final pulumi.Input<String?>? projectId,

  /// ID of the secret in secret manager (not the full resource name).
  required final pulumi.Input<String> secret,

  /// List of secret versions to mount for this secret. If empty, the "latest" version of the secret will be made available in a file named after the secret under the mount point. Structure is documented below.
  final pulumi.Input<List<FunctionSecretVolumeVersion>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'projectId': ?projectId,
      'secret': secret,
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionSecretVolumeVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionSecretVolumeVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionSecretVolumeVersion.fromMap),
      ),
    );
  }
}
