// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection.dart';

/// {@template pulumi_remote_copy_to_remote_args_doc}
/// The set of arguments for CopyToRemote.
/// {@endtemplate}
/// {@macro pulumi_remote_copy_to_remote_args_doc}
class const CopyToRemoteArgs({
  /// The parameters with which to connect to the remote host.
  required final pulumi.Input<Connection> connection,

  /// The destination path on the remote host. Any necessary parent directories will be created automatically. When the remote path is an existing directory, the source file or directory will be copied into that directory. When the source is a file and the remote path is an existing file, that file will be overwritten. When the source is a directory and the remote path an existing file, the copy will fail.
  required final pulumi.Input<String> remotePath,

  /// An [asset or an archive](https://www.pulumi.com/docs/concepts/assets-archives/) to upload as the source of the copy. The item will be copied as-is; archives like .tgz will not be unpacked. Directories are copied recursively, overwriting existing files.
  required final pulumi.Input<dynamic> source,

  /// Trigger replacements on changes to this input.
  final pulumi.Input<List<dynamic>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          pulumi.Input.mapInputValue<Connection, Map<String, dynamic>>(
            connection,
            (value) => value.toMap(),
          ),
      'remotePath': remotePath,
      'source': source,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeObjectInput(
        map['connection'],
        Connection.fromMap,
      ),
      remotePath: pulumi.decodeInput(map['remotePath'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], (value) => value),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
