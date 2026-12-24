// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_gcs_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_file_remote_response_osconfig_v1alpha.dart';

/// A remote or local file.
class const OSPolicyResourceFileResponseOsconfigV1alpha({
  /// Defaults to false. When false, files are subject to validations based on the file type: Remote: A checksum must be specified. Cloud Storage: An object generation number must be specified.
  required final pulumi.Input<bool> allowInsecure,

  /// A Cloud Storage object.
  required final pulumi.Input<OSPolicyResourceFileGcsResponseOsconfigV1alpha>
  gcs,

  /// A local path within the VM to use.
  required final pulumi.Input<String> localPath,

  /// A generic remote file.
  required final pulumi.Input<OSPolicyResourceFileRemoteResponseOsconfigV1alpha>
  remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': allowInsecure,
      'gcs':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileGcsResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'localPath': localPath,
      'remote':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileRemoteResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeObjectInput(
        map['gcs'],
        OSPolicyResourceFileGcsResponseOsconfigV1alpha.fromMap,
      ),
      localPath: pulumi.decodeInput(map['localPath'], pulumi.decodeString),
      remote: pulumi.decodeObjectInput(
        map['remote'],
        OSPolicyResourceFileRemoteResponseOsconfigV1alpha.fromMap,
      ),
    );
  }
}
