// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_gcs.dart';
import 'ospolicy_resource_file_remote.dart';

/// A remote or local file.
class const OSPolicyResourceFile({
  /// Defaults to false. When false, files are subject to validations based on the file type: Remote: A checksum must be specified. Cloud Storage: An object generation number must be specified.
  final pulumi.Input<bool?>? allowInsecure,

  /// A Cloud Storage object.
  final pulumi.Input<OSPolicyResourceFileGcs?>? gcs,

  /// A local path within the VM to use.
  final pulumi.Input<String?>? localPath,

  /// A generic remote file.
  final pulumi.Input<OSPolicyResourceFileRemote?>? remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': ?allowInsecure,
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceFileGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'localPath': ?localPath,
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceFileRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        OSPolicyResourceFileGcs.fromMap,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        OSPolicyResourceFileRemote.fromMap,
      ),
    );
  }
}
